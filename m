From: "I-Al-Istannen" <I-Al-Istannen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jreleaser-cli: init at 1.13.1
Date: Sun, 07 Apr 2024 09:32:36 +0000
Message-ID: <301914.c2041386359@nixpkgs.nixlore.dev>
In-Reply-To: <301914@nixpkgs.nixlore.dev>
References: <301914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301914#issuecomment-2041386359
X-GitHub-Login: I-Al-Istannen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Providing them to it using Nix / nixpkgs sounds like would fix the resource problem. It's not possible to download things inside a Nix build derivation, anyway.

Of course it is, that is what fixed-output derivations are for. The gradle build would have to be a fixed output derivation no matter what you do, nix doesn't have any other support for it as far as I can tell. The java packaging in story in nix is a bit of a disaster.

> I can't help but feel a little suspicious about that...

That is pretty normal for gradle stuff, I think :P Most ship their own gradle wrapper which automatically downloads the build tools version you need.
