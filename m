From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: 0.10.1 -> 0.10.3
Date: Sat, 16 Dec 2023 15:11:45 +0000
Message-ID: <274180.c1858840396@nixpkgs.nixlore.dev>
In-Reply-To: <274180@nixpkgs.nixlore.dev>
References: <274180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274180#issuecomment-1858840396
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dixslyf I think you could dismiss your own review – as a workaround I just requested your re-review though.

Regarding the way forward, my rough understanding of the situation: As we use the binary upstream pre-compiled AppImage as of now, we are bound to the compiled better-sqlite3 version shipped in that image. Thus we could:

- wait for upstream to also build their AppImage against electron 28 with node module 118 API
- try to monkey-/ binary patch that image somehow
- fully build logseq from source.

It'd be awesome for a source-based distro to achieve the latest, but I myself have exactly zero experience of how to build Electron stuff in Nix the least painful way.
