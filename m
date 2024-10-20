From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tomlplusplus: improve derivation
Date: Sun, 20 Oct 2024 17:05:31 +0000
Message-ID: <338825.rc1807894249@nixpkgs.nixlore.dev>
In-Reply-To: <338825.patch.6e6fc8e967a8@nixpkgs.nixlore.dev>
References: <338825@nixpkgs.nixlore.dev> <338825.patch.6e6fc8e967a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338825#discussion_r1807894249
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tomlplusplus/package.nix b/pkgs/by-name/to/tomlplusplus/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "tomlplusplus";
> +  version = "3.4.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "marzer";
> +    repo = "tomlplusplus";
> +    rev = "v${finalAttrs.version}";

```suggestion
    rev = "refs/tags/v${finalAttrs.version}";
```
