From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] init: icann-rdap
Date: Sat, 28 Jun 2025 04:44:06 +0000
Message-ID: <415265.rc2173121634@nixpkgs.nixlore.dev>
In-Reply-To: <415265.patch.8fabbe90e079@nixpkgs.nixlore.dev>
References: <415265@nixpkgs.nixlore.dev> <415265.patch.8fabbe90e079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415265#discussion_r2173121634
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icann-rdap/package.nix b/pkgs/by-name/ic/icann-rdap/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-2R6GrcuksEOk8GiVkFhMljS12V2n0J1rCw9MCOtwMjA=";
> +
> +  nativeBuildInputs = [ perl ];
> +
> +  doCheck = !stdenv.hostPlatform.isDarwin;

```suggestion
  # reason
  doCheck = !stdenv.hostPlatform.isDarwin;
```
