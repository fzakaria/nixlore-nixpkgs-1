From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tocpdf: init at 0.3.3
Date: Wed, 12 Jun 2024 08:00:25 +0000
Message-ID: <319145.rc1636003969@nixpkgs.nixlore.dev>
In-Reply-To: <319145.patch.4098898ff6d5@nixpkgs.nixlore.dev>
References: <319145@nixpkgs.nixlore.dev> <319145.patch.4098898ff6d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319145#discussion_r1636003969
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tocpdf/package.nix b/pkgs/by-name/to/tocpdf/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    pname = "tocPDF";
> +    inherit version;
> +    hash = "sha256-B+UcvyjWceVErf1uDyGGTGwKBCGHmSOF19Vbk15cPp8=";
> +  };
> +
> +  build-system = with python3Packages; [
> +    setuptools
> +    wheel

```suggestion
```
Doesn't seem to be needed.
