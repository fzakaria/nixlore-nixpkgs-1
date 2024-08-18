From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npmFixupHook: extract from npmInstallHook
Date: Sun, 18 Aug 2024 05:30:58 +0000
Message-ID: <335504.r2244215558@nixpkgs.nixlore.dev>
In-Reply-To: <335504@nixpkgs.nixlore.dev>
References: <335504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335504#pullrequestreview-2244215558
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure about this, due to what I wrote below, and also because overriding the fixup phase seems wrong. Additionally, I was thinking of this option when I wrote my last comment in https://github.com/NixOS/nixpkgs/pull/328544 and I decided not to suggest it, because the official [stdenv fixup docs state](https://nixos.org/manual/nixpkgs/unstable/#ssec-fixup-phase):

> The fixup phase performs (Nix-specific) post-processing actions on the files installed under $out by the install phase.
