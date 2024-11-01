From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.term-image: init at 0.7.2
Date: Fri, 01 Nov 2024 10:09:15 +0000
Message-ID: <347924.rc1825661279@nixpkgs.nixlore.dev>
In-Reply-To: <347924.patch.9675082459ed@nixpkgs.nixlore.dev>
References: <347924@nixpkgs.nixlore.dev> <347924.patch.9675082459ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347924#discussion_r1825661279
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/term-image/default.nix b/pkgs/development/python-modules/term-image/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "term-image";
> +  version = "0.7.2";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.7";

```suggestion
```

has not been available for a long time
