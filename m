From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppad: init at 20250000.2
Date: Sat, 25 Jan 2025 13:10:01 +0000
Message-ID: <376408.rc1929540261@nixpkgs.nixlore.dev>
In-Reply-To: <376408.patch.5f6a595b6916@nixpkgs.nixlore.dev>
References: <376408@nixpkgs.nixlore.dev> <376408.patch.5f6a595b6916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376408#discussion_r1929540261
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cppad/package.nix b/pkgs/by-name/cp/cppad/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "cppad";
> +  version = "20250000.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "coin-or";
> +    repo = "CppAD";
> +    rev = "${finalAttrs.version}";

```suggestion
    tag = "${finalAttrs.version}";
```
