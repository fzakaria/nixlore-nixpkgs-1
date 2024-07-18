From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] popping-dikr: init at 1.1.2
Date: Thu, 18 Jul 2024 07:32:48 +0000
Message-ID: <327904.rc1682351179@nixpkgs.nixlore.dev>
In-Reply-To: <327904.patch.923dadfb6587@nixpkgs.nixlore.dev>
References: <327904@nixpkgs.nixlore.dev> <327904.patch.923dadfb6587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327904#discussion_r1682351179
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/popping-dikr/package.nix b/pkgs/by-name/po/popping-dikr/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "popping-dikr";
> +  version = "1.1.2";
> +
> +  src = fetchgit {
> +    url = "https://github.com/muslimDevCommunity/PoppingDikr.git";
> +    #url = "https://github.com/IbrahimOuhamou/popping-dikr.git";

```suggestion
```
