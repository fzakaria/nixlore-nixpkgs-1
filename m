From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] asusctl: 6.1.4 -> 6.1.7
Date: Mon, 17 Feb 2025 17:29:19 +0000
Message-ID: <382874.rc1958588060@nixpkgs.nixlore.dev>
In-Reply-To: <382874.patch.96affbbfdf68@nixpkgs.nixlore.dev>
References: <382874@nixpkgs.nixlore.dev> <382874.patch.96affbbfdf68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382874#discussion_r1958588060
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asusctl/package.nix b/pkgs/by-name/as/asusctl/package.nix
> @@ -93,6 +94,8 @@ rustPlatform.buildRustPackage rec {
>        --add-needed ${lib.getLib libxkbcommon}/lib/libxkbcommon.so.0
>    '';
>  
> +  passthru.updateScript = nix-update-script { };

This remains unnecessary.
