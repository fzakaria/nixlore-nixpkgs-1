From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] seabios refactors
Date: Wed, 02 Oct 2024 21:51:44 +0000
Message-ID: <342692.rc1785287252@nixpkgs.nixlore.dev>
In-Reply-To: <342692.rc1785237501@nixpkgs.nixlore.dev>
References: <342692@nixpkgs.nixlore.dev> <342692.rc1785237501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342692#discussion_r1785287252
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seabios/package.nix b/pkgs/by-name/se/seabios/package.nix
> @@ -1,11 +1,37 @@
> [...]
> +  lib,
> +  acpica-tools,
> +  fetchgit,
> +  python3,
> +  stdenv,
> +  writeText,
> +  # Configurable options
> +  ___build-type ? "csm",

Fascinating. I actually got a similar thing when I was working on `starsector`. Leave it as is then.
