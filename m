From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freelens-bin: init at 1.6.1
Date: Wed, 14 May 2025 21:55:51 +0000
Message-ID: <407120.rc2089812284@nixpkgs.nixlore.dev>
In-Reply-To: <407120.r2841601021@nixpkgs.nixlore.dev>
References: <407120@nixpkgs.nixlore.dev> <407120.r2841601021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407120#discussion_r2089812284
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freelens/darwin.nix b/pkgs/by-name/fr/freelens/darwin.nix
> @@ -0,0 +1,32 @@
> [...]
> +  pname,
> +  version,
> +  src,
> +  meta,
> +  undmg,
> +}:
> +
> +stdenv.mkDerivation {

```suggestion
stdenvNoCC.mkDerivation {
```
