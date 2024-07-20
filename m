From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langgraph: init at 0.1.9 python3Packages.langgraph-sdk: init at 0.1.26 langgraph-cli: init at 0.1.49
Date: Sat, 20 Jul 2024 00:06:24 +0000
Message-ID: <328540.rc1685164290@nixpkgs.nixlore.dev>
In-Reply-To: <328540.rc1685129012@nixpkgs.nixlore.dev>
References: <328540@nixpkgs.nixlore.dev> <328540.rc1685129012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328540#discussion_r1685164290
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9957,6 +9957,8 @@ with pkgs;
>  
>    jump = callPackage ../tools/system/jump { };
>  
> +  langgraph-cli = python3Packages.callPackage ../development/python-modules/langgraph-cli { };

Will do. Found https://discourse.nixos.org/t/ci-will-soon-enforce-pkgs-by-name-for-new-packages/38098 that documents the change. (Can you tell I'm fairly new at this? ;)
