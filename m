From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tocpdf: init at 0.3.3
Date: Wed, 12 Jun 2024 08:03:28 +0000
Message-ID: <319145.rc1636007805@nixpkgs.nixlore.dev>
In-Reply-To: <319145.patch.4098898ff6d5@nixpkgs.nixlore.dev>
References: <319145@nixpkgs.nixlore.dev> <319145.patch.4098898ff6d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319145#discussion_r1636007805
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tocpdf/package.nix b/pkgs/by-name/to/tocpdf/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  dependencies = with python3Packages; [
> +    click
> +    pdfplumber
> +    pypdf
> +    tika
> +    tqdm
> +  ];
> +

```suggestion

  # no test
  doCheck = false;

```
It's better to add a comment to mark that no test in this package.
