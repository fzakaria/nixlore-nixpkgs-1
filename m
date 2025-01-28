From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchCargoVendor: support other registries
Date: Tue, 28 Jan 2025 14:25:39 +0000
Message-ID: <377558.c2619152996@nixpkgs.nixlore.dev>
In-Reply-To: <377558@nixpkgs.nixlore.dev>
References: <377558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377558#issuecomment-2619152996
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Honestly, I am not sure if `fetchCargoTarball` support this.

It is supported by `fetchCargoTarball` using [NIX_CRATES_INDEX](https://github.com/NixOS/nixpkgs/blob/f469b91f014df0c8514229d39f1f6b8f7090c677/pkgs/build-support/rust/fetch-cargo-tarball/default.nix#L110-L117).
