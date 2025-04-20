From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ouch: 0.5.1 -> 0.6.1
Date: Sun, 20 Apr 2025 02:09:37 +0000
Message-ID: <399938.rc2051616759@nixpkgs.nixlore.dev>
In-Reply-To: <399938.patch.5187ecc76d79@nixpkgs.nixlore.dev>
References: <399938@nixpkgs.nixlore.dev> <399938.patch.5187ecc76d79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399938#discussion_r2051616759
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ou/ouch/package.nix b/pkgs/by-name/ou/ouch/package.nix
> @@ -58,6 +63,7 @@ rustPlatform.buildRustPackage rec {
>      maintainers = with maintainers; [
>        figsoda
>        psibi
> +      krovuxdev

You should add yourself as a maintainer in a separate commit (same pull request is fine) as per https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions.
