From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: init at 0.0.1-alpha.1
Date: Tue, 13 May 2025 23:45:09 +0000
Message-ID: <406881.rc2087777678@nixpkgs.nixlore.dev>
In-Reply-To: <406881.patch.191a76089168@nixpkgs.nixlore.dev>
References: <406881@nixpkgs.nixlore.dev> <406881.patch.191a76089168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406881#discussion_r2087777678
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/ty/package.nix b/pkgs/by-name/ty/ty/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  cargoBuildFlags = [
> +    "--package"
> +    "ty"
> +  ];
> +
> +  # Tests require python3
> +  doCheck = false;

I may be missing why this is an issue but... why?
