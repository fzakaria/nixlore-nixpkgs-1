From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.pkgs.pgvecto-rs: fix cross build
Date: Mon, 10 Mar 2025 20:16:50 +0000
Message-ID: <387807.rc1987961240@nixpkgs.nixlore.dev>
In-Reply-To: <387807.rc1986301565@nixpkgs.nixlore.dev>
References: <387807@nixpkgs.nixlore.dev> <387807.rc1986301565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387807#discussion_r1987961240
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgvecto-rs/Cargo.lock b/pkgs/servers/sql/postgresql/ext/pgvecto-rs/Cargo.lock
> @@ -577,8 +577,7 @@ checksum = "41c270e7540d725e65ac7f1b212ac8ce349719624d7bcff99f8e2e488e8cf03f"
>  [[package]]
>  name = "cee-scape"
>  version = "0.2.0"
> -source = "registry+https://github.com/rust-lang/crates.io-index"
> -checksum = "4d67dfb052149f779f77e9ce089cea126e00657e8f0d11dafc7901fde4291101"
> +source = "git+https://github.com/rhelmot/cee-scape.git?rev=a7a46f10c957560fcf56f2f574da4f2713bae40e#a7a46f10c957560fcf56f2f574da4f2713bae40e"

Indeed. I think I'm going to hold off on merging this PR and treat it as a testing ground/rfc until some of these patches land upstream. If that takes too long, I will vendor the patches, but I really prefer not to add patch files to nixpkgs...
