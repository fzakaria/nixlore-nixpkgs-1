From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Tue, 14 Oct 2025 16:56:46 +0000
Message-ID: <421125.rc2429859890@nixpkgs.nixlore.dev>
In-Reply-To: <421125.rc2417030574@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev> <421125.rc2417030574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#discussion_r2429859890
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix

@YorikSar As a maintainer, i would like to understand the purlParts for debugging purposes. I expect that once i put something in meta, I get the exact same field in my meta. In addition once something may get overwritten, i would like to understand why i do not see a PURL (one of the fields missing, .e.g). It should not get dropped silently
