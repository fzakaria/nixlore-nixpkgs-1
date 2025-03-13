From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] pulsemeeter: init at 1.2.14
Date: Thu, 13 Mar 2025 04:29:27 +0000
Message-ID: <389421.rc1992757163@nixpkgs.nixlore.dev>
In-Reply-To: <389421.r2680512301@nixpkgs.nixlore.dev>
References: <389421@nixpkgs.nixlore.dev> <389421.r2680512301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389421#discussion_r1992757163
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulsemeeter/package.nix b/pkgs/by-name/pu/pulsemeeter/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    repo = "pulsemeeter";
> +    rev = "v${version}";
> +    hash = "sha256-QTXVE5WvunsjLS8I1rgX34BW1mT1UY+cRxURwXiQp5A=";
> +  };
> +
> +  build-system = [
> +    python3.pkgs.setuptools
> +    python3.pkgs.wheel

```suggestion
```
