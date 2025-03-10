From: "eopb" <eopb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {catfs,catppuccinifier-cli,cfdyndns,cicero-tui}: use fetchCargoVendor
Date: Mon, 10 Mar 2025 16:50:53 +0000
Message-ID: <388733.rc1987676895@nixpkgs.nixlore.dev>
In-Reply-To: <388733@nixpkgs.nixlore.dev>
References: <388733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388733#discussion_r1987676895
X-GitHub-Login: eopb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-information/package.nix b/pkgs/by-name/ca/cargo-information/package.nix

`cargo-information` should probably be removed from the set since the package is being removed in https://github.com/NixOS/nixpkgs/pull/388511
