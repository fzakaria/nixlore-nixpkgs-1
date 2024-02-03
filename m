From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ludtwig: 0.8.0 -> 0.8.2
Date: Sat, 03 Feb 2024 17:12:18 +0000
Message-ID: <285799.c1925398107@nixpkgs.nixlore.dev>
In-Reply-To: <285799@nixpkgs.nixlore.dev>
References: <285799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285799#issuecomment-1925398107
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @MalteJanz, it looks like you provided wrong hash for source. You can remove whole hash and run `nix-build -E 'with import <nixpkgs> {}; callPackage ./package.nix {}' -v` to build package locally. The new, correct hash should appear in the logs.
