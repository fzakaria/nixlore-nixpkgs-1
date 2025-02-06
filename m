From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papers: 47.0 -> 47.3
Date: Thu, 06 Feb 2025 12:23:08 +0000
Message-ID: <379765.rc1944631662@nixpkgs.nixlore.dev>
In-Reply-To: <379765.patch.278f6f9b59df@nixpkgs.nixlore.dev>
References: <379765@nixpkgs.nixlore.dev> <379765.patch.278f6f9b59df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379765#discussion_r1944631662
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/papers/package.nix b/pkgs/by-name/pa/papers/package.nix

Are the `NIX_CFLAGS_COMPILE` still necessary? On Linux, you can replace `stdenv` with `clangStdenv` to check.
