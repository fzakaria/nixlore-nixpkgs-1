From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle-dependency-tree-diff: init at 1.2.1
Date: Sun, 27 Apr 2025 06:24:02 +0000
Message-ID: <394440.rc2062386628@nixpkgs.nixlore.dev>
In-Reply-To: <394440.patch.562ce9384457@nixpkgs.nixlore.dev>
References: <394440@nixpkgs.nixlore.dev> <394440.patch.562ce9384457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394440#discussion_r2062386628
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gradle-dependency-tree-diff/package.nix b/pkgs/by-name/gr/gradle-dependency-tree-diff/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "gradle-dependency-tree-diff";
> +  version = "1.2.1";
> +  src = fetchFromGitHub {
> +    owner = "JakeWharton";
> +    repo = "dependency-tree-diff";
> +    tag = "${finalAttrs.version}";

```suggestion
    tag = finalAttrs.version;
```
