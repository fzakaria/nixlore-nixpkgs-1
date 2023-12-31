From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] termineter: init at 1.0.4
Date: Sun, 31 Dec 2023 11:09:52 +0000
Message-ID: <277125.rc1438865852@nixpkgs.nixlore.dev>
In-Reply-To: <277125.patch.1b5e7c498436@nixpkgs.nixlore.dev>
References: <277125@nixpkgs.nixlore.dev> <277125.patch.1b5e7c498436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277125#discussion_r1438865852
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/smoke-zephyr/default.nix b/pkgs/development/python-modules/smoke-zephyr/default.nix
> @@ -0,0 +1,25 @@
> +{ buildPythonPackage
> +, fetchFromGitHub
> +, lib
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "smoke-zephyr";
> +  version = "2.0.1";

```suggestion
  version = "2.0.1";
  format = "setuptools";

  disabled = pythonOlder "3.7";
```
