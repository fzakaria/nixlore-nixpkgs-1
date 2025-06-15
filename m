From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.fireworks-ai: 0.15.13 -> 0.17.16
Date: Sun, 15 Jun 2025 05:01:00 +0000
Message-ID: <416762.rc2147428439@nixpkgs.nixlore.dev>
In-Reply-To: <416762.rc2147400006@nixpkgs.nixlore.dev>
References: <416762@nixpkgs.nixlore.dev> <416762.rc2147400006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416762#discussion_r2147428439
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fireworks-ai/default.nix b/pkgs/development/python-modules/fireworks-ai/default.nix
> @@ -25,29 +36,98 @@
>    tqdm,
>  }:
>  
> +let
> +  asyncstdlib-fw = buildPythonPackage rec {

They're private forks that are only used in this package (which isn't open-source).

If you still think they belong at the top level, I can move them.
