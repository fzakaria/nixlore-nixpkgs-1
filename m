From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.whenever: init at 0.3.4
Date: Tue, 20 Feb 2024 22:16:42 +0000
Message-ID: <290139.rc1496603517@nixpkgs.nixlore.dev>
In-Reply-To: <290139.patch.58db08b5312b@nixpkgs.nixlore.dev>
References: <290139@nixpkgs.nixlore.dev> <290139.patch.58db08b5312b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290139#discussion_r1496603517
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/whenever/default.nix b/pkgs/development/python-modules/whenever/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "whenever";
> +  version = "0.3.4";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.8.1";

```suggestion
  disabled = pythonOlder "3.8";
```
we usually do not bother which patch versions and this is likely a overeagerly contraint from upstream anyway.
