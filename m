From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] switch-to-configuration: bump deps and add more logging
Date: Sun, 06 Jul 2025 02:34:02 +0000
Message-ID: <422798.rc2187897754@nixpkgs.nixlore.dev>
In-Reply-To: <422798.rc2187884547@nixpkgs.nixlore.dev>
References: <422798@nixpkgs.nixlore.dev> <422798.rc2187884547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422798#discussion_r2187897754
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/Cargo.toml b/pkgs/by-name/sw/switch-to-configuration-ng/src/Cargo.toml

Because of semver, presumably crates of the same patch version will remain compatible
