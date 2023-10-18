From: "nrabulinski" <nrabulinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bemoji: init at 0.3.0
Date: Wed, 18 Oct 2023 14:56:27 +0000
Message-ID: <261852.rc1364032530@nixpkgs.nixlore.dev>
In-Reply-To: <261852.r1685314568@nixpkgs.nixlore.dev>
References: <261852@nixpkgs.nixlore.dev> <261852.r1685314568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261852#discussion_r1364032530
X-GitHub-Login: nrabulinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -40537,6 +40537,8 @@ with pkgs;
>  
>    bemenu = callPackage ../applications/misc/bemenu { };
>  
> +  bemoji = callPackage ../applications/misc/bemoji { };

New top-level package with no special requirements. Should just be in `by-name`
