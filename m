From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cgproxy, nixos/cgproxy: init at 0.20
Date: Mon, 11 Dec 2023 10:18:52 +0000
Message-ID: <273492.rc1422250008@nixpkgs.nixlore.dev>
In-Reply-To: <273492.patch.9f1722ba81b0@nixpkgs.nixlore.dev>
References: <273492@nixpkgs.nixlore.dev> <273492.patch.9f1722ba81b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273492#discussion_r1422250008
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cg/cgproxy/package.nix b/pkgs/by-name/cg/cgproxy/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pname = "cgproxy";
> +  version = "0.20";
> +
> +  src = fetchFromGitHub {
> +    owner = "springzfx";
> +    repo = finalAttrs.pname;
> +    hash = "sha256-mI57YGB0wG2ePHb8HXFth6g7QXrz8x5gGv2or0oBrEA=";
> +    rev = "v${finalAttrs.version}";

```suggestion
    repo = "cgproxy";
    rev = "v${finalAttrs.version}";
    hash = "sha256-mI57YGB0wG2ePHb8HXFth6g7QXrz8x5gGv2or0oBrEA=";
```
repo will always be this, no matter what pname is.
