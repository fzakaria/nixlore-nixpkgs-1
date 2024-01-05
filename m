From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm: 0.20.0 -> unstable-2023-12-29, add Qt6 support
Date: Fri, 05 Jan 2024 07:29:34 +0000
Message-ID: <278680.rc1442569770@nixpkgs.nixlore.dev>
In-Reply-To: <278680.rc1441862481@nixpkgs.nixlore.dev>
References: <278680@nixpkgs.nixlore.dev> <278680.rc1441862481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278680#discussion_r1442569770
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/qt6-packages.nix b/pkgs/top-level/qt6-packages.nix
> @@ -58,6 +58,10 @@ makeScopeWithSplicing' {
>      suffix = "qt6";
>    };
>  
> +  # Not a library, but we do want it to be built for every qt version there
> +  # is, to allow users to choose the right build if needed.

Reworded a little bit.
