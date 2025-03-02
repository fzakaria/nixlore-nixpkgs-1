From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Abnes-font: init 1.0.0
Date: Sun, 02 Mar 2025 01:15:23 +0000
Message-ID: <386241.rc1976519211@nixpkgs.nixlore.dev>
In-Reply-To: <386241.patch.5cceda2be9cf@nixpkgs.nixlore.dev>
References: <386241@nixpkgs.nixlore.dev> <386241.patch.5cceda2be9cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386241#discussion_r1976519211
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/abnes-font/default.nix b/pkgs/data/fonts/abnes-font/default.nix

New packages should be added to `pkgs/by-name`. Please consult the [documentation](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md) for more information. Right now, there's no way to access this package from its attribute set, so I'm not sure how you even managed to build it.
