From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.kaleido: init at 0.2.1
Date: Tue, 03 Sep 2024 04:37:13 +0000
Message-ID: <339136.rc1741414436@nixpkgs.nixlore.dev>
In-Reply-To: <339136.patch.7edc3b600d3e@nixpkgs.nixlore.dev>
References: <339136@nixpkgs.nixlore.dev> <339136.patch.7edc3b600d3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339136#discussion_r1741414436
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kaleido/default.nix b/pkgs/development/python-modules/kaleido/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  fetchurl,
> +  autoPatchelfHook,
> +  expat,
> +  libGL,
> +  nspr,
> +  nss,
> +  sqlite,
> +  system ? builtins.currentSystem,

```suggestion
```
