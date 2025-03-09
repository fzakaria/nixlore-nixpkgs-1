From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.pkgs.pgvecto-rs: fix cross build
Date: Sun, 09 Mar 2025 11:46:57 +0000
Message-ID: <387807.rc1986301565@nixpkgs.nixlore.dev>
In-Reply-To: <387807.patch.7d4f89aae0a8@nixpkgs.nixlore.dev>
References: <387807@nixpkgs.nixlore.dev> <387807.patch.7d4f89aae0a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387807#discussion_r1986301565
X-GitHub-Login: wolfgangwalther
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

Not sure what to do about this. This URL will also not be able stable once you need to rebase that PR. Even worse, when it's merged and you delete your fork, this URL will be gone, too.
