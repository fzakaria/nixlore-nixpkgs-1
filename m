From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yamlfmt: 0.12.1 -> 0.13.0
Date: Tue, 25 Jun 2024 08:32:29 +0000
Message-ID: <322310.rc1652255386@nixpkgs.nixlore.dev>
In-Reply-To: <322310.rc1652145151@nixpkgs.nixlore.dev>
References: <322310@nixpkgs.nixlore.dev> <322310.rc1652145151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322310#discussion_r1652255386
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yamlfmt/default.nix b/pkgs/development/tools/yamlfmt/default.nix
> @@ -2,18 +2,18 @@
> [...]
> -    sha256 = "sha256-VAXDkD4JLoiTomCNtuex/ZEAZtWDEEg5cxETYemvQW8=";
> +    hash = "sha256-B1bRYG7ldewdyK8K2Yy5liQcEqv/3/67cQD8JKp8vQI=";
>    };
>  
>    vendorHash = "sha256-UfULQw7wAEJjTFp6+ACF5Ki04eFKeUEgmbt1c8pUolA=";
>  
> -  doCheck = false;
> +  ldflags = [ "-s" "-w" ];

> I don't have confidence. We should fill git ref as pdfcpu or these src.rev.

Let's use `src.rev` for now.
