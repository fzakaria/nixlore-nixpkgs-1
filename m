From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvlcpp: init 0.1.0-unstable-2024-02-04
Date: Fri, 01 Nov 2024 11:05:31 +0000
Message-ID: <348562.r2409886780@nixpkgs.nixlore.dev>
In-Reply-To: <348562@nixpkgs.nixlore.dev>
References: <348562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348562#pullrequestreview-2409886780
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Output looks reasonable
```
/nix/store/7zp08vxz61xd1nrw6pnhm71q2n7kzncz-libvlcpp-0.1.0-unstable-2024-02-04
├── include
│   └── vlcpp
│       ├── common.hpp
│       ├── Dialog.hpp
│       ├── Equalizer.hpp
│       ├── EventManager.hpp
│       ├── Instance.hpp
│       ├── Internal.hpp
│       ├── MediaDiscoverer.hpp
│       ├── Media.hpp
│       ├── MediaLibrary.hpp
│       ├── MediaList.hpp
│       ├── MediaListPlayer.hpp
│       ├── MediaPlayer.hpp
│       ├── Picture.hpp
│       ├── RendererDiscoverer.hpp
│       ├── structures.hpp
│       └── vlc.hpp
├── lib
│   └── pkgconfig
│       └── libvlcpp.pc
└── nix-support
    └── propagated-build-inputs
```
Does the package really require `vlc`? The pkg-config file only mentions libvlc.
