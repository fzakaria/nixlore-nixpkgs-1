From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workout-tracker: init at 0.10.5
Date: Mon, 25 Mar 2024 20:04:22 +0000
Message-ID: <296361.rc1538168432@nixpkgs.nixlore.dev>
In-Reply-To: <296361.patch.050f4664b55e@nixpkgs.nixlore.dev>
References: <296361@nixpkgs.nixlore.dev> <296361.patch.050f4664b55e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296361#discussion_r1538168432
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/workout-tracker/package.nix b/pkgs/by-name/wo/workout-tracker/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    hash = "sha256-vMUNc5sBM02UvevETnDUqgDrnSifmIK+MCTJOgotjrE=";
> +  };
> +
> +  vendorHash = null;
> +
> +  doCheck = false;
> +
> +  proxyVendor = true;

Why is that required?
