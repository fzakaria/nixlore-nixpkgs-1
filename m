From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] angryoxide: init at 0.8.28
Date: Wed, 28 Aug 2024 22:55:21 +0000
Message-ID: <329021.rc1735371852@nixpkgs.nixlore.dev>
In-Reply-To: <329021.rc1735370994@nixpkgs.nixlore.dev>
References: <329021@nixpkgs.nixlore.dev> <329021.rc1735370994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329021#discussion_r1735371852
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7051,6 +7051,12 @@
>      githubId = 12715461;
>      name = "Anders Bo Rasmussen";
>    };
> +  fvckgrimm = {
> +    email = "nixpkgs@grimm.wtf";
> +    github = "fvkgrimm";

also the file should be `nixfmt`'d after rebasing on `master`
