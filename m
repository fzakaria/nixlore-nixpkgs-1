From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-ofi-nccl: new package at 1.13.2
Date: Sat, 28 Feb 2026 23:46:29 +0000
Message-ID: <374089.rc2868028163@nixpkgs.nixlore.dev>
In-Reply-To: <374089.patch.3f808a879ce9@nixpkgs.nixlore.dev>
References: <374089@nixpkgs.nixlore.dev> <374089.patch.3f808a879ce9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374089#discussion_r2868028163
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-ofi-nccl/package.nix b/pkgs/by-name/aw/aws-ofi-nccl/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation {
> +  name = "aws-ofi-nccl";
> +  src = fetchFromGitHub {
> +    owner = "aws";
> +    repo = "aws-ofi-nccl";
> +    rev = "v1.13.2-aws";

outdated, could you bump to [v1.18.0](https://github.com/aws/aws-ofi-nccl/releases/tag/v1.18.0)

also, please use tag instead of rev

```suggestion
    tag = "v1.13.2-aws";
```
