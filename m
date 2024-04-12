From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] charmcraft: init at 2.6.0
Date: Fri, 12 Apr 2024 09:07:52 +0000
Message-ID: <303369.rc1562273414@nixpkgs.nixlore.dev>
In-Reply-To: <303369.patch.cb4d1f740326@nixpkgs.nixlore.dev>
References: <303369@nixpkgs.nixlore.dev> <303369.patch.cb4d1f740326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303369#discussion_r1562273414
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/macaroonbakery/default.nix b/pkgs/development/python-modules/macaroonbakery/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  fixtures,
> +  pytestCheckHook,
> +  mock,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "macaroonbakery";
> +  version = "1.3.4";

Can we set pyproject = true?
