From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipbus-uhal: init at 2.8.16
Date: Mon, 25 Nov 2024 15:07:36 +0000
Message-ID: <357608.rc1856781396@nixpkgs.nixlore.dev>
In-Reply-To: <357608.patch.1e4b13179731@nixpkgs.nixlore.dev>
References: <357608@nixpkgs.nixlore.dev> <357608.patch.1e4b13179731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357608#discussion_r1856781396
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2466,6 +2466,12 @@
> [...]
>      keys = [ { fingerprint = "A3E1 C409 B705 50B3 BF41  492B 5684 0A61 4DBE 37AE"; } ];
>    };
> +  bashsu = {
> +    name = "Joeal Subash";
> +    email = "joeal.subash@cern.ch";
> +    github = "joealsubash";
> +    githubId = 98759349;
> +  };

Please separate this into a separate commit *before the main one*, titled `maintainers: add bashsu`
