From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsx2: darwin support, add maintainer
Date: Sun, 23 Jun 2024 16:57:53 +0000
Message-ID: <320122.c2185152896@nixpkgs.nixlore.dev>
In-Reply-To: <320122@nixpkgs.nixlore.dev>
References: <320122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320122#issuecomment-2185152896
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@afh That's a good point - my gut tells me this should only be declared as a `x86_64-darwin` derivation, and then `aarch64-darwin` can download this anyway by using Nix config / extra platforms.

@NixOS/darwin-maintainers thoughts on this?
