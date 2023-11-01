From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntpd-rs: 0.3.7 -> 1.1.0, add module & test
Date: Wed, 01 Nov 2023 15:10:33 +0000
Message-ID: <264593.rc1378930923@nixpkgs.nixlore.dev>
In-Reply-To: <264593.rc1378285594@nixpkgs.nixlore.dev>
References: <264593@nixpkgs.nixlore.dev> <264593.rc1378285594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264593#discussion_r1378930923
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ntpd-rs/default.nix b/pkgs/tools/networking/ntpd-rs/default.nix
> @@ -5,36 +5,30 @@
> [...]
> -  cargoHash = "sha256-6FUVkr3uock43ZBHuMEVIZ5F8Oh8wMifh2EokMWv4hU=";
> +  cargoHash = "sha256-kYPIFOCWTrn9zayIaYGSESFIM7r7N+laf8bYQVCUKRc=";
>  
>    checkFlags = [
>      # doesn't find the testca
>      "--skip=keyexchange::tests::key_exchange_roundtrip"
> -    # seems flaky
> +    # seems flaky?

Since the new version it seems to always fail.
