From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkbootimage: init at 2.3-unstable-2022-05-26
Date: Thu, 30 Nov 2023 07:18:21 +0000
Message-ID: <270950.rc1410247749@nixpkgs.nixlore.dev>
In-Reply-To: <270950@nixpkgs.nixlore.dev>
References: <270950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270950#discussion_r1410247749
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10906,6 +10906,8 @@ with pkgs;
>      withMinimal = false;
>    };
>  
> +  mkbootimage = callPackage ../tools/misc/mkbootimage { };

We can add this package to pkgs/by-name.
This is because it does not require any arguments to call and does not have a namespace like python-modules.
