From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruffle: nightly-2024-11-07 -> nightly-2025-01-04
Date: Mon, 13 Jan 2025 16:30:46 +0000
Message-ID: <371012.rc1913473821@nixpkgs.nixlore.dev>
In-Reply-To: <371012.rc1912509216@nixpkgs.nixlore.dev>
References: <371012@nixpkgs.nixlore.dev> <371012.rc1912509216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371012#discussion_r1913473821
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/ruffle/package.nix b/pkgs/by-name/ru/ruffle/package.nix
> @@ -97,9 +102,9 @@ rustPlatform.buildRustPackage {
>    cargoLock = {
>      lockFile = ./Cargo.lock;

SGTM, thanks for chiming in; one of us will probably do this at some point in a future PR. Thanks your work before me, as well! As long as I am healthy and able I'll try to continue to participate in maintainership of the Ruffle derivation indefinitely, and obviously it's a simple matter to re-add yourself anyways.

I know Ruffle has been gearing up for a "stable" release in the near future. My plan is that we can add some NixOS tests to ensure Ruffle is functioning properly and make maintainership of Ruffle low-touch, with automatic updating and testing to take care of the majority of the work.
