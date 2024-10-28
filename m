From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Mon, 28 Oct 2024 04:56:53 +0000
Message-ID: <347194.rc1818375730@nixpkgs.nixlore.dev>
In-Reply-To: <347194.rc1818179248@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev> <347194.rc1818179248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#discussion_r1818375730
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cmsdials/default.nix b/pkgs/development/python-modules/cmsdials/default.nix
> @@ -11,6 +11,8 @@
>  }:
>  
>  buildPythonPackage rec {
> +  __structuredAttrs = true;
> +

The choice is nearly arbitrary :sweat_smile:  -- it is a package I maintain that uses `pythonRelaxDepsHook`, and I don't have to ask the maintainers if they agree to switch `__structucredAttrs = true`.
