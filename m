From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unilang: init at 0.13
Date: Fri, 19 Jul 2024 22:59:33 +0000
Message-ID: <326527.rc1685089670@nixpkgs.nixlore.dev>
In-Reply-To: <326527.patch.f4dc4ddaa805@nixpkgs.nixlore.dev>
References: <326527@nixpkgs.nixlore.dev> <326527.patch.f4dc4ddaa805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326527#discussion_r1685089670
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unilang/package.nix b/pkgs/by-name/un/unilang/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +    repo = "unilang";
> +    rev = "V" + finalAttrs.version;
> +    hash = "sha256-GWY9FtbX3+FrxRSKWPcJKXm43tWF6AHggjaLr3YtN/8=";
> +    fetchSubmodules = true;
> +  };
> +
> +  nativeBuildInputs = [
> +    libsForQt5.qt5.qtbase

```suggestion
    qt5.qtbase
```

It should work.
