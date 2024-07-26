From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emscripten: 3.1.55 -> 3.1.64
Date: Fri, 26 Jul 2024 14:12:07 +0000
Message-ID: <326633.c2252861886@nixpkgs.nixlore.dev>
In-Reply-To: <326633@nixpkgs.nixlore.dev>
References: <326633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326633#issuecomment-2252861886
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 326633` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  11 packages marked as broken and skipped:

- faust2alqt
- faust2alsa
- faust2jack
- faust2jaqt
- faust2sc
- teleport
- teleport.client
- teleport_15
- teleport_15.client
- teleport_16
- teleport_16.client

  1 package failed to build:

- rerun

  11 packages built:

- binaryen
- emscripten
- faust (faust2)
- faust2csound
- faust2firefox
- faust2jackrust
- faust2ladspa
- faust2lv2
- pagefind
- tinygo
- vlang
