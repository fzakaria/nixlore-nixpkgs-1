From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] compressDrv and compressDrvWeb follow up
Date: Tue, 06 Aug 2024 17:30:52 +0000
Message-ID: <332752.rc1705891339@nixpkgs.nixlore.dev>
In-Reply-To: <332752.patch.cbd09efda265@nixpkgs.nixlore.dev>
References: <332752@nixpkgs.nixlore.dev> <332752.patch.cbd09efda265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332752#discussion_r1705891339
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/zopfli/default.nix b/pkgs/tools/compression/zopfli/default.nix
> @@ -34,6 +34,7 @@ stdenv.mkDerivation rec {
>      '';
>      platforms = platforms.unix;
>      license = licenses.asl20;
> +    mainProgram = "zopfli";

Let's move this and the `zstd` one to a separate PR.
