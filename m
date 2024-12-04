From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.beanquery: init at 0.1.0
Date: Wed, 04 Dec 2024 08:11:32 +0000
Message-ID: <325917.rc1868922162@nixpkgs.nixlore.dev>
In-Reply-To: <325917.patch.ea3e2b7b8332@nixpkgs.nixlore.dev>
References: <325917@nixpkgs.nixlore.dev> <325917.patch.ea3e2b7b8332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325917#discussion_r1868922162
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16525,6 +16525,8 @@ with pkgs;
>  
>    bean-add = callPackage ../applications/office/beancount/bean-add.nix { };
>  
> +  beanquery = with python3.pkgs; toPythonApplication beanquery;

This could also be done in pkgs/by-name, but it is fine like this too.
