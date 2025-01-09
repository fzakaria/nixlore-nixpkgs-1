From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Thu, 09 Jan 2025 17:04:02 +0000
Message-ID: <287852.rc1909172976@nixpkgs.nixlore.dev>
In-Reply-To: <287852.r2539223326@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.r2539223326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r1909172976
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/vocabs/bresenham/default.nix b/pkgs/development/compilers/factor-lang/vocabs/bresenham/default.nix

How about moving it to `pkgs/development/factor-vocabs/bresenham/default.nix`?

This would decouple the vocabulary package expressions from the compiler toolchain and keep them aligned with other language-specific libraries.
