From: "ozwaldorf" <ozwaldorf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgx-dcap-default-qpl: init at version 1.21
Date: Mon, 06 Oct 2025 11:32:56 +0000
Message-ID: <338278.rc2405850269@nixpkgs.nixlore.dev>
In-Reply-To: <338278.rc2405729551@nixpkgs.nixlore.dev>
References: <338278@nixpkgs.nixlore.dev> <338278.rc2405729551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338278#discussion_r2405850269
X-GitHub-Login: ozwaldorf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sg/sgx-dcap-default-qpl/package.nix b/pkgs/by-name/sg/sgx-dcap-default-qpl/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  curl,
> +  openssl,
> +  boost,
> +  sgx-sdk,
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "sgx-dcap-default-qpl";
> +  version = "1.21";

1.22 doesn't include this anymore from what I can read - they recommend using the old version
