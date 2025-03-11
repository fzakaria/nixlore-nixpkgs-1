From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-color-output: init at 2.5.1
Date: Tue, 11 Mar 2025 15:09:23 +0000
Message-ID: <384824.rc1989511400@nixpkgs.nixlore.dev>
In-Reply-To: <384824.rc1989302041@nixpkgs.nixlore.dev>
References: <384824@nixpkgs.nixlore.dev> <384824.rc1989302041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384824#discussion_r1989511400
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docker-color-output/package.nix b/pkgs/by-name/do/docker-color-output/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    owner = "devemio";
> +    repo = pname;
> +    rev = "${version}";
> +    hash = "sha256-rnCZ+6t6iOiLBynp1EPshO+/otAdtu8yy1FqFkYB07w=";
> +  };
> +
> +  vendorHash = null;
> +

I'm tempted to open a PR to make `buildGoModule` add this updateScript automatically if not yet present, wdyt?
