From: "mrgiles" <mrgiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cloudquery: init at 6.11.2
Date: Wed, 04 Dec 2024 07:00:57 +0000
Message-ID: <357718.rc1868818282@nixpkgs.nixlore.dev>
In-Reply-To: <357718.rc1867536888@nixpkgs.nixlore.dev>
References: <357718@nixpkgs.nixlore.dev> <357718.rc1867536888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357718#discussion_r1868818282
X-GitHub-Login: mrgiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudquery/package.nix b/pkgs/by-name/cl/cloudquery/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  vendorHash = "sha256-9YvsVflHr4QSVCYCcWg1Okmncc1sNteMJEAdz92BIgI=";
> +
> +  CGO_ENABLED = 0;
> +
> +  modRoot = "cli";
> +
> +  # Some checks fail to download deps
> +  doCheck = false;

Thanks for reviewing. I need to read over this and run some tests to see what works.
