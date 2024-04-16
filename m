From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] meshlab: 2022.02 -> 2023.12
Date: Tue, 16 Apr 2024 17:47:21 +0000
Message-ID: <299049.rc1567742521@nixpkgs.nixlore.dev>
In-Reply-To: <299049.patch.835c1cbf1084@nixpkgs.nixlore.dev>
References: <299049@nixpkgs.nixlore.dev> <299049.patch.835c1cbf1084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299049#discussion_r1567742521
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/corto/package.nix b/pkgs/by-name/co/corto/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "corto";
> +  version = "unstable-2023-06-27";
> +
> +  src = fetchFromGitHub {
> +    owner = "cnr-isti-vclab";
> +    repo = finalAttrs.pname;

```suggestion
    repo = "corto";
```
If pname is appended with something like `-headless` or `-patched` this doesn't make sense anymore.
