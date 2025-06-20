From: "peromage" <peromage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rime-wanxiang: add data updater
Date: Fri, 20 Jun 2025 05:39:30 +0000
Message-ID: <418310.rc2158091414@nixpkgs.nixlore.dev>
In-Reply-To: <418310.rc2158006271@nixpkgs.nixlore.dev>
References: <418310@nixpkgs.nixlore.dev> <418310.rc2158006271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418310#discussion_r2158091414
X-GitHub-Login: peromage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16832,4 +16832,6 @@ with pkgs;
>    davis = callPackage ../by-name/da/davis/package.nix {
>      php = php83; # https://github.com/tchapi/davis/issues/195
>    };
> +
> +  rime-wanxiang-pro = callPackage ../by-name/ri/rime-wanxiang/package-pro.nix { };

I was thinking of merging them but considered that handling the nuance between those two could make the code less readable. However, I saw your comment below. It seems to be a perfect timing the author merges two repos.
