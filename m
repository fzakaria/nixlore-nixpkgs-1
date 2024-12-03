From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cloudquery: init at 6.11.2
Date: Tue, 03 Dec 2024 11:19:39 +0000
Message-ID: <357718.rc1867536888@nixpkgs.nixlore.dev>
In-Reply-To: <357718.patch.d5a20c03aa47@nixpkgs.nixlore.dev>
References: <357718@nixpkgs.nixlore.dev> <357718.patch.d5a20c03aa47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357718#discussion_r1867536888
X-GitHub-Login: Aleksanaa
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

We can partially skip test, see https://nixos.org/manual/nixpkgs/unstable/#ssec-skip-go-tests
