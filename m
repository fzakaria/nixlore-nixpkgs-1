From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opener: init at 0.1.5
Date: Fri, 20 Dec 2024 18:21:35 +0000
Message-ID: <364141.rc1894255333@nixpkgs.nixlore.dev>
In-Reply-To: <364141.rc1894171449@nixpkgs.nixlore.dev>
References: <364141@nixpkgs.nixlore.dev> <364141.rc1894171449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364141#discussion_r1894255333
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opener/package.nix b/pkgs/by-name/op/opener/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    repo = "opener";
> +    tag = "v${version}";
> +    hash = "sha256-pp2jn4J6gYyZky5rVBaai9sVVqvPgM+fGryseM58WEI=";
> +  };
> +
> +  vendorHash = "sha256-xwMRWEwrG12QevVVTMC9OTdjIBoxR1AHkoa6OErPpF4=";
> +
> +  passthru = {

Done
