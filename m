From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.grpcio-tools: 1.65.1 -> 1.66.2
Date: Wed, 09 Oct 2024 06:03:15 +0000
Message-ID: <346856.c2401386314@nixpkgs.nixlore.dev>
In-Reply-To: <346856@nixpkgs.nixlore.dev>
References: <346856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346856#issuecomment-2401386314
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 346856` at 290459c3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  :fast_forward: 6 packages marked as broken and skipped:

- chatgpt-retrieval-plugin
- python311Packages.apache-beam
- python311Packages.dm-sonnet
- python311Packages.private-gpt
- python311Packages.tensorflow-datasets
- python312Packages.apache-beam

  :x: 16 packages failed to build:

- home-assistant-component-tests.github
- openroad <https://gist.github.com/natsukium/599da4b0a6da19ffe6214791c49dd22b>
- python311Packages.aiogithubapi
- python311Packages.betterproto <https://gist.github.com/natsukium/16668fc6e21c78ffde020867aa98114b>
- python311Packages.dask-yarn
- python311Packages.sigstore
- python311Packages.sigstore-protobuf-specs
- python311Packages.skein <https://gist.github.com/natsukium/269c4169b7f1a1c70e7c4692e9a6ef78>
- python311Packages.weaviate-client <https://gist.github.com/natsukium/619b4a5053a81ca1717a77ab1556e01e>
- python312Packages.aiogithubapi
- python312Packages.betterproto <https://gist.github.com/natsukium/70dee65086b60475406750b8bf4f2b38>
- python312Packages.dask-yarn
- python312Packages.sigstore
- python312Packages.sigstore-protobuf-specs
- python312Packages.skein <https://gist.github.com/natsukium/64e82d6982719dd59b56f32bdeef5c42>
- python312Packages.weaviate-client <https://gist.github.com/natsukium/93fb10bbde8fa6d76dcdf503a75f0372>

  :white_check_mark: 26 packages built:

- anki
- anki.doc
- anki.man
- exo
- ki
- lndmanage
- manim (python312Packages.manim)
- manim-slides
- mnemosyne
- mypy-protobuf (python312Packages.mypy-protobuf)
- opensnitch-ui
- or-tools
- or-tools.python (python312Packages.ortools ,python312Packages.ortools.python)
- python311Packages.grpcio-tools
- python311Packages.grpcio-tools.dev
- python311Packages.llama-index-vector-stores-qdrant
- python311Packages.manim
- python311Packages.manim-slides
- python311Packages.mypy-protobuf
- python311Packages.ortools (python311Packages.ortools.python)
- python311Packages.qdrant-client
- python312Packages.grpcio-tools
- python312Packages.grpcio-tools.dev
- python312Packages.manim-slides
- python312Packages.qdrant-client
- warpinator
