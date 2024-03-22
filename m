From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tenv: init 1.2.0
Date: Fri, 22 Mar 2024 10:04:14 +0000
Message-ID: <297642.rc1535338455@nixpkgs.nixlore.dev>
In-Reply-To: <297642.patch.0bbf8e0e9af7@nixpkgs.nixlore.dev>
References: <297642@nixpkgs.nixlore.dev> <297642.patch.0bbf8e0e9af7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297642#discussion_r1535338455
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tenv/package.nix b/pkgs/by-name/te/tenv/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    sha256 = "sha256-yLNdBwKF6Jts661P+YZhFGNr71TG7Scb6RGvFxTLqYQ=";
> +  };
> +
> +  vendorHash = "sha256-GGWiP1rIDF6qxST2ZmnKNkgbS+15hxaCs1d1+UEiYgU=";
> +
> +  # Disable tests since it requires network access and relies on the
> +  # presence of release.hashicorp.com
> +  doCheck = false;

```suggestion
  # Tests disabled for requiring network access to release.hashicorp.com
  doCheck = false;
```
