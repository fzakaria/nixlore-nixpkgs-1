From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruffle: nightly-2024-11-07 -> nightly-2025-01-04
Date: Sun, 12 Jan 2025 23:09:05 +0000
Message-ID: <371012.rc1912561226@nixpkgs.nixlore.dev>
In-Reply-To: <371012.rc1912509216@nixpkgs.nixlore.dev>
References: <371012@nixpkgs.nixlore.dev> <371012.rc1912509216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371012#discussion_r1912561226
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/ruffle/package.nix b/pkgs/by-name/ru/ruffle/package.nix
> @@ -97,9 +102,9 @@ rustPlatform.buildRustPackage {
>    cargoLock = {
>      lockFile = ./Cargo.lock;

The new fetcher was designed for git dependencies. I don't think there is any other reason to use it.
