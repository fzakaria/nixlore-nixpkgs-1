From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htb-toolkit: add platforms metadata
Date: Thu, 07 Mar 2024 19:58:14 +0000
Message-ID: <289772.rc1516748134@nixpkgs.nixlore.dev>
In-Reply-To: <289772.patch.ad8f3a891f9e@nixpkgs.nixlore.dev>
References: <289772@nixpkgs.nixlore.dev> <289772.patch.ad8f3a891f9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289772#discussion_r1516748134
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/htb-toolkit/package.nix b/pkgs/by-name/ht/htb-toolkit/package.nix
> @@ -61,9 +61,10 @@ rustPlatform.buildRustPackage {
> [...]
>    meta = with lib; {
>      description = "Play Hack The Box directly on your system";
> +    mainProgram = "htb-toolkit";
>      homepage = "https://github.com/D3vil0p3r/htb-toolkit";
> -    license = licenses.gpl3Plus;
>      maintainers = with maintainers; [ d3vil0p3r ];
> -    mainProgram = "htb-toolkit";
> +    platforms = platforms.unix;

FYI buildRustPackage already sets this
