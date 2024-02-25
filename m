From: "jaki161" <jaki161@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] invidious-router: init at 1.1
Date: Sun, 25 Feb 2024 18:25:36 +0000
Message-ID: <291384.rc1501872529@nixpkgs.nixlore.dev>
In-Reply-To: <291384.rc1501863917@nixpkgs.nixlore.dev>
References: <291384@nixpkgs.nixlore.dev> <291384.rc1501863917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291384#discussion_r1501872529
X-GitHub-Login: jaki161
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/invidious-router/package.nix b/pkgs/by-name/in/invidious-router/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    hash = "sha256-6apw+UnhDSuPa9QB3S8b8Ej3NJTK+UCdbDjC2LkhLIg=";
> +  };
> +
> +  vendorHash = "sha256-c03vYidm8SkoesRVQZdg/bCp9LIpdTmpXdfwInlHBKk=";
> +
> +  doCheck = true;
> +
> +  meta = with lib; {

Makes sense to me, I just used "with" because I considered it to be the standard way of doing this.
