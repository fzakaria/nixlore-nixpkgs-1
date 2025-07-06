From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] switch-to-configuration: bump deps and add more logging
Date: Sun, 06 Jul 2025 02:35:19 +0000
Message-ID: <422798.rc2187897920@nixpkgs.nixlore.dev>
In-Reply-To: <422798.rc2187884547@nixpkgs.nixlore.dev>
References: <422798@nixpkgs.nixlore.dev> <422798.rc2187884547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422798#discussion_r2187897920
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/Cargo.toml b/pkgs/by-name/sw/switch-to-configuration-ng/src/Cargo.toml

Yeah I'll bump rust-ini, looks like there was a release 3 days ago that will allow for us to not use the git dep
