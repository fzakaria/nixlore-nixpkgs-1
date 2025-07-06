From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] switch-to-configuration: bump deps and add more logging
Date: Sun, 06 Jul 2025 02:01:28 +0000
Message-ID: <422798.rc2187890355@nixpkgs.nixlore.dev>
In-Reply-To: <422798.rc2187884547@nixpkgs.nixlore.dev>
References: <422798@nixpkgs.nixlore.dev> <422798.rc2187884547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422798#discussion_r2187890355
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/Cargo.toml b/pkgs/by-name/sw/switch-to-configuration-ng/src/Cargo.toml

I see. I don't understand why cargo accepts a patch version if it will not be pinned to it, but that doesn't matter right now. Well, could you maybe un-git-dep `rust-ini`?
