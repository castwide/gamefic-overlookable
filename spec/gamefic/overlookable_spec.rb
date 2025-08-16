# frozen_string_literal: true

RSpec.describe Gamefic::Overlookable do
  let(:plot) {
    klass = Class.new(Gamefic::Plot) do
      include Gamefic::Standard

      seed do
        @room = make Gamefic::Standard::Room, name: 'room', description: 'A room with four walls and a ceiling.'
        @room.overlook 'walls//four', 'ceiling'
      end

      introduction do |actor|
        actor.parent = @room
      end
    end

    klass.new
  }

  it 'has a version number' do
    expect(Gamefic::Overlookable::VERSION).not_to be nil
  end

  it 'provides a default implementation' do
    actor = plot.introduce
    actor.perform 'look walls'
    expect(actor.messages).to include("There's nothing special about the walls.")
    actor.perform 'look ceiling'
    expect(actor.messages).to include("There's nothing special about the ceiling.")
  end

  it 'adds scenery from parameters' do
    thing = plot.make(Gamefic::Standard::Thing, name: 'thing', description: 'A thing with a bump.', scenery: ['bump'])
    expect(thing.children).to be_one
    expect(thing.children.first).to be_a(Gamefic::Standard::Scenery)
    expect(thing.children.first.name).to eq('bump')
  end

  it 'adds rubble from parameters' do
    thing = plot.make(Gamefic::Standard::Thing, name: 'thing', description: 'A thing with a bump.', rubble: ['bump'])
    expect(thing.children).to be_one
    expect(thing.children.first).to be_a(Gamefic::Standard::Rubble)
    expect(thing.children.first.name).to eq('bump')
  end
end
