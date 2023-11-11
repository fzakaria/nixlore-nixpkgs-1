From: "ekimber" <ekimber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mev-boost: init at 1.6
Date: Sat, 11 Nov 2023 01:47:28 +0000
Message-ID: <266712.rc1390084728@nixpkgs.nixlore.dev>
In-Reply-To: <266712.rc1389890404@nixpkgs.nixlore.dev>
References: <266712@nixpkgs.nixlore.dev> <266712.rc1389890404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266712#discussion_r1390084728
X-GitHub-Login: ekimber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -37132,6 +37132,8 @@ with pkgs;
>  
>    masari = callPackage ../applications/blockchains/masari { };
>  
> +  mev-boost = callPackage ../applications/blockchains/mev-boost { };

Thanks for the review. I have implemented all of your suggested changes
