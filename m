From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] switch-to-configuration: bump deps and add more logging
Date: Sun, 06 Jul 2025 01:40:05 +0000
Message-ID: <422798.rc2187884547@nixpkgs.nixlore.dev>
In-Reply-To: <422798.patch.e0f6a6f804df@nixpkgs.nixlore.dev>
References: <422798@nixpkgs.nixlore.dev> <422798.patch.e0f6a6f804df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422798#discussion_r2187884547
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/Cargo.toml b/pkgs/by-name/sw/switch-to-configuration-ng/src/Cargo.toml

These updates feel a bit arbitrary. `anyhow`, `glob`, `log`, `regex` and `rust-ini` also have had updates, while the ones you did update look insignificant, except maybe for `nix`. `rust-ini` could be a tagged release again too if we update. Any reason why you did these specific updates?
