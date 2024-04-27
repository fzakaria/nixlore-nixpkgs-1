From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperspeedcube: init at 1.0.6
Date: Sat, 27 Apr 2024 15:47:26 +0000
Message-ID: <307226.rc1581849875@nixpkgs.nixlore.dev>
In-Reply-To: <307226.r2026668521@nixpkgs.nixlore.dev>
References: <307226@nixpkgs.nixlore.dev> <307226.r2026668521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307226#discussion_r1581849875
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hyperspeedcube/default.nix b/pkgs/games/hyperspeedcube/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +     "key-names-1.5.1" = "sha256-ZO3mlCoUHCaMnxD2vQno6GNx0+JmwZ8OiqpyveiVfvc=";
> +    };
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +    xorg.libxcb.dev

```suggestion
    (lib.getDev libxcb)
```
