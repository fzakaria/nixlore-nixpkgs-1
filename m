From: "themg95" <themg95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spotube: add aarch64 support
Date: Fri, 27 Sep 2024 09:16:07 +0000
Message-ID: <344837.rc1778304183@nixpkgs.nixlore.dev>
In-Reply-To: <344837.rc1778285996@nixpkgs.nixlore.dev>
References: <344837@nixpkgs.nixlore.dev> <344837.rc1778285996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344837#discussion_r1778304183
X-GitHub-Login: themg95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotube/package.nix b/pkgs/by-name/sp/spotube/package.nix
> @@ -75,12 +77,19 @@ let
>      '';
>    };
>  
> +  arch = if system == "x86_64-linux" then "x86_64" else "aarch64";

Done
