From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruffle: nightly-2024-11-07 -> nightly-2025-01-04
Date: Mon, 13 Jan 2025 16:15:39 +0000
Message-ID: <371012.rc1913452200@nixpkgs.nixlore.dev>
In-Reply-To: <371012.rc1912509216@nixpkgs.nixlore.dev>
References: <371012@nixpkgs.nixlore.dev> <371012.rc1912509216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371012#discussion_r1913452200
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/ruffle/package.nix b/pkgs/by-name/ru/ruffle/package.nix
> @@ -97,9 +102,9 @@ rustPlatform.buildRustPackage {
>    cargoLock = {
>      lockFile = ./Cargo.lock;

I don't know anything about the Rust tooling in Nix, but I would be ecstatic if we could get rid of the need to include the cargo.lock file in Nixpkgs. Sounds like we can with no major downsides. So please go for it.

@GovanifY seems busy and hasn't participated a whole ton with ruffle maintainership in Nixpkgs, it might be about time to remove them from maintainers so we can stop bothering them for now.
