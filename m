From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openfoam-com: init at 2412 (plus 2406)
Date: Thu, 20 Feb 2025 16:13:24 +0000
Message-ID: <329213.rc1963886201@nixpkgs.nixlore.dev>
In-Reply-To: <329213.patch.e1cdf0d0c54b@nixpkgs.nixlore.dev>
References: <329213@nixpkgs.nixlore.dev> <329213.patch.e1cdf0d0c54b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329213#discussion_r1963886201
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openfoam-com/generic.nix b/pkgs/by-name/op/openfoam-com/generic.nix
> @@ -0,0 +1,270 @@
> [...]
> +    scotch_6 = scotch.overrideAttrs (prev: rec {
> +      version = "6.1.3";
> +
> +      src = fetchFromGitLab {
> +        domain = "gitlab.inria.fr";
> +        owner = "scotch";
> +        repo = "scotch";
> +        rev = "v${version}";

```suggestion
        tag = "v${version}";
```
