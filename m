From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opener: init at 0.1.5
Date: Fri, 20 Dec 2024 14:33:08 +0000
Message-ID: <364141.rc1894012731@nixpkgs.nixlore.dev>
In-Reply-To: <364141.patch.e443609d4543@nixpkgs.nixlore.dev>
References: <364141@nixpkgs.nixlore.dev> <364141.patch.e443609d4543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364141#discussion_r1894012731
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opener/package.nix b/pkgs/by-name/op/opener/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +buildGoModule rec {
> +  pname = "opener";
> +  version = "0.1.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "superbrothers";
> +    repo = "opener";
> +    rev = "refs/tags/v${version}";

```suggestion
    tag = "v${version}";
```
New and now preferred.
