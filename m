From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z-library-desktop: init at 3.1.0
Date: Wed, 29 Oct 2025 00:06:07 +0000
Message-ID: <399610.rc2471398992@nixpkgs.nixlore.dev>
In-Reply-To: <399610.patch.0576bbbc9ddd@nixpkgs.nixlore.dev>
References: <399610@nixpkgs.nixlore.dev> <399610.patch.0576bbbc9ddd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399610#discussion_r2471398992
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/z-/z-library-desktop/package.nix b/pkgs/by-name/z-/z-library-desktop/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +  keytar = buildNpmPackage (finalAttrs: {
> +    pname = "keytar";
> +    version = "7.9.0";
> +
> +    src = fetchFromGitHub {
> +      owner = "atom";
> +      repo = "node-keytar";
> +      rev = "v${finalAttrs.version}";

```suggestion
      tag = "v${finalAttrs.version}";
```
