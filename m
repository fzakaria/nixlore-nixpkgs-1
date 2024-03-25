From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minixml: 3.3.1 -> 4.0.3
Date: Mon, 25 Mar 2024 06:03:23 +0000
Message-ID: <298852.rc1537091622@nixpkgs.nixlore.dev>
In-Reply-To: <298852.patch.80d2500bb1d9@nixpkgs.nixlore.dev>
References: <298852@nixpkgs.nixlore.dev> <298852.patch.80d2500bb1d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298852#discussion_r1537091622
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/minixml/default.nix b/pkgs/development/libraries/minixml/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "4.0.2";
>  
>    src = fetchFromGitHub {
>      owner = "michaelrsweet";
>      repo = "mxml";
>      rev = "v${version}";
> -    sha256 = "sha256-l7GUA+vlSECi/72eU3Y9COpGtLTRh3vYcHUi+uRkCn8=";
> +    sha256 = "sha256-Vv99TyP+Dw+JxJ7XqYRzeueMxQx9nnj7NKrfsUxitAo=";

```suggestion
    hash = "sha256-Vv99TyP+Dw+JxJ7XqYRzeueMxQx9nnj7NKrfsUxitAo=";
```
