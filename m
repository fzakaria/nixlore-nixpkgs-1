From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.stevedore: 5.3.0 -> 5.4.0
Date: Wed, 04 Dec 2024 17:21:55 +0000
Message-ID: <361758.rc1869981352@nixpkgs.nixlore.dev>
In-Reply-To: <361758.patch.6cb776b31c7b@nixpkgs.nixlore.dev>
References: <361758@nixpkgs.nixlore.dev> <361758.patch.6cb776b31c7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361758#discussion_r1869981352
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stevedore/default.nix b/pkgs/development/python-modules/stevedore/default.nix
> @@ -11,14 +11,14 @@
>  
>  buildPythonPackage rec {
>    pname = "stevedore";
> -  version = "5.3.0";
> +  version = "5.4.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

stevedore v5.4.0 [dropped Py3.8 support](https://github.com/openstack/stevedore/commit/d7d64d62a7ac5c167d498c4bc23517ccb33ca37a)
```suggestion
  disabled = pythonOlder "3.9";
```
