From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nf-test: ensure makeWrapper is restricted to nativeBuildInputs
Date: Fri, 13 Sep 2024 10:19:18 +0000
Message-ID: <341532.rc1758601565@nixpkgs.nixlore.dev>
In-Reply-To: <341532@nixpkgs.nixlore.dev>
References: <341532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341532#discussion_r1758601565
X-GitHub-Login: rollf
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

Okay, thanks for this @SFrijters . If I change my PR (which I'm happy to do), this will clash. Could you rather not change the nextflow derivation in your PR and simply wait till mine is merged?
