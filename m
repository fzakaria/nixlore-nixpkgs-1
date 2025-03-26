From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] warehouse: init at 2.0.2
Date: Wed, 26 Mar 2025 15:22:57 +0000
Message-ID: <393407.rc2014423814@nixpkgs.nixlore.dev>
In-Reply-To: <393407.patch.1d2cd5bfbbbf@nixpkgs.nixlore.dev>
References: <393407@nixpkgs.nixlore.dev> <393407.patch.1d2cd5bfbbbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393407#discussion_r2014423814
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/warehouse/package.nix b/pkgs/by-name/wa/warehouse/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "warehouse";
> +  version = "2.0.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "flattool";
> +    repo = "warehouse";
> +    rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
