From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] widevine-cdm: add aarch64 support
Date: Tue, 27 Aug 2024 01:54:51 +0000
Message-ID: <337261.rc1732018131@nixpkgs.nixlore.dev>
In-Reply-To: <337261.patch.e332e2cfb9d5@nixpkgs.nixlore.dev>
References: <337261@nixpkgs.nixlore.dev> <337261.patch.e332e2cfb9d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337261#discussion_r1732018131
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/misc/widevine-cdm.nix b/pkgs/applications/networking/browsers/misc/widevine-cdm.nix
> @@ -1,34 +1,74 @@
> [...]
> +    src = fetchFromGitHub {
> +      owner = "AsahiLinux";
> +      repo = "${name}";
> +      rev = "7a3928fe1342fb07d96f61c2b094e3287588958b";
> +      sha256 = "sha256-XI1y4pVNpXS+jqFs0KyVMrxcULOJ5rADsgvwfLF6e0Y=";
> +    };
> +
> +    installPhase = ''

Do we need an entire extra derivation just do this?
