From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.beancount: 2.3.6 -> 3.1.0
Date: Wed, 19 Feb 2025 16:29:25 +0000
Message-ID: <371541.rc1962005790@nixpkgs.nixlore.dev>
In-Reply-To: <371541.patch.ec096a0f4190@nixpkgs.nixlore.dev>
References: <371541@nixpkgs.nixlore.dev> <371541.patch.ec096a0f4190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371541#discussion_r1962005790
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beangulp/default.nix b/pkgs/development/python-modules/beangulp/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    hash = "sha256-h7xLHwEyS+tOI7v6Erp12VfVnxOf4930++zghhC3in4=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [
> +    beancount
> +    chardet

```suggestion
    beancount
    beautifulsoup4
    chardet
```
