From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.undetected-chromedriver: init at 3.5.4
Date: Sun, 31 Dec 2023 12:01:23 +0000
Message-ID: <277808.rc1438872485@nixpkgs.nixlore.dev>
In-Reply-To: <277808.patch.f6e856666663@nixpkgs.nixlore.dev>
References: <277808@nixpkgs.nixlore.dev> <277808.patch.f6e856666663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277808#discussion_r1438872485
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/undetected-chromedriver/default.nix b/pkgs/development/python-modules/undetected-chromedriver/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +, fetchFromGitHub
> +, pythonOlder
> +, selenium
> +, requests
> +, websockets
> +}:
> +
> +buildPythonPackage rec {

```suggestion
buildPythonPackage {
```
you can remove the rec if we hardcode the repo name
