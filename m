From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruffle: nightly-2024-11-07 -> nightly-2025-01-04
Date: Sun, 12 Jan 2025 22:58:00 +0000
Message-ID: <371012.rc1912559375@nixpkgs.nixlore.dev>
In-Reply-To: <371012.rc1912509216@nixpkgs.nixlore.dev>
References: <371012@nixpkgs.nixlore.dev> <371012.rc1912509216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371012#discussion_r1912559375
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/ruffle/package.nix b/pkgs/by-name/ru/ruffle/package.nix
> @@ -97,9 +102,9 @@ rustPlatform.buildRustPackage {
>    cargoLock = {
>      lockFile = ./Cargo.lock;

I thought about doing this but I didn't want to  partially revert the changes made in commit f8cbc3c2811337e08b02c9113f01a0f70b900bf4 and I don't want to assume that git dependencies should be replaced with the new fetcher. 

Though if this is permitted then I can update the PR to use cargoHash. @jchv @GovanifY thoughts?
