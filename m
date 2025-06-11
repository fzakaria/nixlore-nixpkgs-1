From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild-ng: enable by default
Date: Wed, 11 Jun 2025 20:48:39 +0000
Message-ID: <415640.c2964133242@nixpkgs.nixlore.dev>
In-Reply-To: <415640@nixpkgs.nixlore.dev>
References: <415640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415640#issuecomment-2964133242
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think a package option is more sane. Overlays have established performance costs, and nixpkgs has moved towards package options generally.
