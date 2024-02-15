From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacedrive: 0.1.4 -> 0.2.4
Date: Thu, 15 Feb 2024 23:16:07 +0000
Message-ID: <287495.rc1491780979@nixpkgs.nixlore.dev>
In-Reply-To: <287495.patch.94908e262b49@nixpkgs.nixlore.dev>
References: <287495@nixpkgs.nixlore.dev> <287495.patch.94908e262b49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287495#discussion_r1491780979
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spacedrive/package.nix b/pkgs/by-name/sp/spacedrive/package.nix
> @@ -33,7 +34,7 @@ let
>      platforms = [ "aarch64-darwin" "x86_64-darwin" "x86_64-linux" ];
>      license = lib.licenses.agpl3Plus;
>      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> -    maintainers = with lib.maintainers; [ heisfer mikaelfangel stepbrobd ];
> +    maintainers = with lib.maintainers; [ heisfer mikaelfangel stepbrobd DataHearth ];

Sort in alphabetical order
