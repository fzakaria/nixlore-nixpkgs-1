From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stravaweblib: init at 0.0.8
Date: Sun, 27 Oct 2024 09:33:07 +0000
Message-ID: <350041.rc1818022688@nixpkgs.nixlore.dev>
In-Reply-To: <350041.patch.f12a3771ac27@nixpkgs.nixlore.dev>
References: <350041@nixpkgs.nixlore.dev> <350041.patch.f12a3771ac27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350041#discussion_r1818022688
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stravaweblib/default.nix b/pkgs/development/python-modules/stravaweblib/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  setuptools-scm,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "stravaweblib";
> +  version = "0.0.8";
> +
> +  disabled = pythonOlder "3.4";

I don't think anyone will ever try to use Python 3.4 in the near future with Nixpkgs. I'd remove this, to simplify things.
