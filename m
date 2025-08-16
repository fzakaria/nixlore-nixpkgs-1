From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gui-scale-applet: init at 2.0.0
Date: Sat, 16 Aug 2025 00:39:31 +0000
Message-ID: <422081.rc2280070244@nixpkgs.nixlore.dev>
In-Reply-To: <422081.patch.00502f67b175@nixpkgs.nixlore.dev>
References: <422081@nixpkgs.nixlore.dev> <422081.patch.00502f67b175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422081#discussion_r2280070244
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/gui-scale-applet/package.nix b/pkgs/by-name/gu/gui-scale-applet/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "cosmic-utils";
> +    repo = "gui-scale-applet";
> +    tag = finalAttrs.version;
> +    hash = "sha256-1zCANfgWgDkSTvpvgxzve/ErGel2WF1RxIhv/EdIxxo=";
> +  };
> +
> +  useFetchCargoVendor = true;

```suggestion
```
no need
