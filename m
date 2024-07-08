From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.paho-mqtt_2: init at 2.1.0
Date: Mon, 08 Jul 2024 08:52:16 +0000
Message-ID: <325122.rc1668250596@nixpkgs.nixlore.dev>
In-Reply-To: <325122.patch.1fd9c06c6e7d@nixpkgs.nixlore.dev>
References: <325122@nixpkgs.nixlore.dev> <325122.patch.1fd9c06c6e7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325122#discussion_r1668250596
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paho-mqtt/1.nix b/pkgs/development/python-modules/paho-mqtt/1.nix
> @@ -0,0 +1,42 @@
> [...]
> +  mock,
> +  six,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "paho-mqtt";
> +  version = "1.6.1";
> +  format = "setuptools";

```suggestion
  pyproject = true;
```
