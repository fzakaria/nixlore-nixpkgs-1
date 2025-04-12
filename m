From: "myypo" <myypo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restate: 1.1.6 -> 1.2.2
Date: Sat, 12 Apr 2025 17:02:36 +0000
Message-ID: <397091.rc2040699395@nixpkgs.nixlore.dev>
In-Reply-To: <397091.rc2036102727@nixpkgs.nixlore.dev>
References: <397091@nixpkgs.nixlore.dev> <397091.rc2036102727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397091#discussion_r2040699395
X-GitHub-Login: myypo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/restate/package.nix b/pkgs/by-name/re/restate/package.nix
> @@ -86,6 +93,14 @@ rustPlatform.buildRustPackage rec {
>    # Feature resolution seems to be failing due to this https://github.com/rust-lang/cargo/issues/7754
>    auditable = false;
>  
> +  checkFlags = [

The short `--skip` variant with whitespace is the only thing that worked for me: https://github.com/NixOS/nixpkgs/pull/382395#issuecomment-2767235965

Unfortunately, it might skip more than necessary.
