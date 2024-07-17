From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] music-assistant: init at 2.0.7
Date: Wed, 17 Jul 2024 14:57:55 +0000
Message-ID: <311927.rc1681211784@nixpkgs.nixlore.dev>
In-Reply-To: <311927.patch.622256abb50b@nixpkgs.nixlore.dev>
References: <311927@nixpkgs.nixlore.dev> <311927.patch.622256abb50b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311927#discussion_r1681211784
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-opensonic/default.nix b/pkgs/development/python-modules/py-opensonic/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  doCheck = false; # no tests
> +
> +  pythonImportsCheck = [
> +    "libopensonic"
> +  ];
> +
> +  meta = with lib; {
> +    description = "A python library to wrap the Open Subsonic REST API";

```suggestion
    description = "Python library to wrap the Open Subsonic REST API";
```
