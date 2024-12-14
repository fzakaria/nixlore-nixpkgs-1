From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cuberite: init at 0-unstable-2024-09-08
Date: Sat, 14 Dec 2024 05:55:39 +0000
Message-ID: <343336.c2542841301@nixpkgs.nixlore.dev>
In-Reply-To: <343336@nixpkgs.nixlore.dev>
References: <343336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343336#issuecomment-2542841301
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm.. are you sure there are supposed to be this many binaries?
```
/nix/store/5jpmq4d4lf74qdsrdml95kwfcym15ljs-cuberite-0-unstable-2024-09-08/
├── bin
│   ├── arraystocoords
│   ├── BoundingBox
│   ├── ByteBuffer
│   ├── CompositeChat
│   ├── coordinates
│   ├── copies
│   ├── creatable
│   ├── cuberite -> Cuberite
│   ├── Cuberite
│   ├── EchoServer
│   ├── EnumInterfaces
│   ├── FastRandom
│   ├── Google
│   ├── GrownBiomeGenVisualiser
│   ├── HTTPMessageParser_file
│   ├── LoadablePieces
│   ├── LuaThreadStress
│   ├── MCADefrag
│   ├── NameLookup
│   ├── PieceGeneratorBFSTree
│   ├── PieceRotation
│   ├── ProtoProxy
│   ├── SchematicFileSerializer
│   ├── StressEvent
│   ├── test
│   │   ├── BasicGeneratorTest
│   │   ├── BlockStateTest
│   │   ├── BlockTypePaletteTest
│   │   ├── BlockTypeRegistryTest
│   │   ├── NoiseSpeedTest
│   │   ├── PalettedBlockAreaTest
│   │   └── UUIDTest
│   └── UrlClientTest
└── include
    ├── BuildInfo.h
    └── Globals.h
```
