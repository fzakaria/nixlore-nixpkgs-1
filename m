From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] overseerr: init at 1.34.0
Date: Tue, 27 May 2025 20:23:50 +0000
Message-ID: <399266.rc2110144660@nixpkgs.nixlore.dev>
In-Reply-To: <399266.patch.4b81ba62e708@nixpkgs.nixlore.dev>
References: <399266@nixpkgs.nixlore.dev> <399266.patch.4b81ba62e708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399266#discussion_r2110144660
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/overseerr/package.nix b/pkgs/by-name/ov/overseerr/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +mkYarnPackage rec {
> +  pname = "overseerr";
> +  version = "1.34.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "sct";
> +    repo = "overseerr";
> +    rev = "v${version}";

nit
```suggestion
    tag = "v${version}";
```
