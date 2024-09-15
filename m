From: "shombando" <shombando@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] halloy: 2024.08 -> 2024.11
Date: Sun, 15 Sep 2024 21:13:02 +0000
Message-ID: <341510.rc1760335138@nixpkgs.nixlore.dev>
In-Reply-To: <341510.rc1759872306@nixpkgs.nixlore.dev>
References: <341510@nixpkgs.nixlore.dev> <341510.rc1759872306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341510#discussion_r1760335138
X-GitHub-Login: shombando
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/halloy/package.nix b/pkgs/by-name/ha/halloy/package.nix
> @@ -43,6 +44,7 @@ rustPlatform.buildRustPackage rec {
>  
>    buildInputs =
>      [
> +      alsa-lib.dev

@Scrumplex thank you, I have made the change and amended the commit.
