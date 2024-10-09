From: "Mikutut" <Mikutut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] azure-cli-extensions.azure-iot: init at 0.25.0
Date: Wed, 09 Oct 2024 08:29:19 +0000
Message-ID: <346752.rc1793098010@nixpkgs.nixlore.dev>
In-Reply-To: <346752.rc1789975557@nixpkgs.nixlore.dev>
References: <346752@nixpkgs.nixlore.dev> <346752.rc1789975557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346752#discussion_r1793098010
X-GitHub-Login: Mikutut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
> @@ -84,6 +84,32 @@
>      meta.maintainers = with lib.maintainers; [ katexochen ];
>    };
>  
> +  azure-iot = mkAzExtension rec {

Fixed
