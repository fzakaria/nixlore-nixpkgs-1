From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.haralyzer: init at 2.4.1
Date: Tue, 10 Sep 2024 10:51:14 +0000
Message-ID: <340315.rc1751724976@nixpkgs.nixlore.dev>
In-Reply-To: <340315.patch.99e301e0d41d@nixpkgs.nixlore.dev>
References: <340315@nixpkgs.nixlore.dev> <340315.patch.99e301e0d41d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340315#discussion_r1751724976
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/haralyzer/default.nix b/pkgs/development/python-modules/haralyzer/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  buildPythonPackage,
> +
> +  # build-system
> +  setuptools,
> +
> +  # dependencies
> +  python-dateutil,
> +  python3Packages,

Can be removed as well.

```suggestion
```
