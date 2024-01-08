From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bugdom2: init at 4.0.0
Date: Mon, 08 Jan 2024 13:13:22 +0000
Message-ID: <279599.rc1444615996@nixpkgs.nixlore.dev>
In-Reply-To: <279599.r1809065125@nixpkgs.nixlore.dev>
References: <279599@nixpkgs.nixlore.dev> <279599.r1809065125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279599#discussion_r1444615996
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -37566,6 +37566,8 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) IOKit Foundation;
>    };
>  
> +  bugdom2 = callPackage ../games/bugdom2 { };

Move to pkgs/by-name hierarchy.
