From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nf-test: ensure makeWrapper is restricted to nativeBuildInputs
Date: Wed, 02 Oct 2024 09:32:08 +0000
Message-ID: <341532.rc1784128490@nixpkgs.nixlore.dev>
In-Reply-To: <341532.rc1758601565@nixpkgs.nixlore.dev>
References: <341532@nixpkgs.nixlore.dev> <341532.rc1758601565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341532#discussion_r1784128490
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/nextflow/default.nix b/pkgs/development/interpreters/nextflow/default.nix
> @@ -24,12 +24,6 @@ stdenv.mkDerivation rec {
> [...]
>    nativeBuildInputs = [
>      makeWrapper
> -    openjdk17
> -    wget
> -    which
> -    gnused
> -    gawk
> -    coreutils

Thanks for the reminder, I've rebased so this PR now again only affects `nf-test` itself.
