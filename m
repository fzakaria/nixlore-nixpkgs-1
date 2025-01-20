From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goverter: init at 1.7.0
Date: Mon, 20 Jan 2025 22:19:21 +0000
Message-ID: <375368.rc1922881980@nixpkgs.nixlore.dev>
In-Reply-To: <375368.patch.79ecd7eca4a7@nixpkgs.nixlore.dev>
References: <375368@nixpkgs.nixlore.dev> <375368.patch.79ecd7eca4a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375368#discussion_r1922881980
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goverter/package.nix b/pkgs/by-name/go/goverter/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-VgwmnB6FP7hlUrZpKun38T4K2YSDl9yYuMjdzsEhCF4=";
> +  };
> +
> +  vendorHash = "sha256-uQ1qKZLRwsgXKqSAERSqf+1cYKp6MTeVbfGs+qcdakE=";
> +
> +  subPackages = [ "cmd/goverter" ];
> +

```suggestion

  passthru.updateScript = nix-update-script { };

```
