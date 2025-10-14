From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitfocus-companion: init at 4.3.4
Date: Tue, 14 Oct 2025 05:47:16 +0000
Message-ID: <418848.rc2427976067@nixpkgs.nixlore.dev>
In-Reply-To: <418848.patch.906bf1dfb571@nixpkgs.nixlore.dev>
References: <418848@nixpkgs.nixlore.dev> <418848.patch.906bf1dfb571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418848#discussion_r2427976067
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitfocus-companion/package.nix b/pkgs/by-name/bi/bitfocus-companion/package.nix
> @@ -0,0 +1,139 @@
> [...]
> +    armv7l-linux = "linux-armv7l";
> +  };
> +in
> +
> +stdenv.mkDerivation rec {
> +  pname = "bitfocus-companion";
> +  version = "4.1.3";
> +

Nit: Add `strictDeps = true;` ([docs](https://github.com/NixOS/nixpkgs/pull/354949/files))
```suggestion

  strictDeps = true;
```
