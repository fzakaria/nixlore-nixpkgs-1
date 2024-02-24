From: "matshch" <matshch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s2n-tls: 1.4.3 -> 1.4.5
Date: Sat, 24 Feb 2024 06:38:59 +0000
Message-ID: <289028.c1962276273@nixpkgs.nixlore.dev>
In-Reply-To: <289028@nixpkgs.nixlore.dev>
References: <289028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289028#issuecomment-1962276273
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumped version to 1.4.5, built `s2n-tls` and `s2n-tls.passthru.tests.nix` successfully on aarch64-darwin.

FYI I was unable to build rustc on current staging with sandbox enabled, but it is not because of my changes.
