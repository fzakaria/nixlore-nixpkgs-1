From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc14: 14-20241116 -> 14.2.1.20250322
Date: Tue, 01 Apr 2025 08:09:01 +0000
Message-ID: <393857.c2768537950@nixpkgs.nixlore.dev>
In-Reply-To: <393857@nixpkgs.nixlore.dev>
References: <393857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393857#issuecomment-2768537950
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In any case I suspect the `tests/ls/acl.sh` failure is not `gcc`-induced, but related to the ACL support on the filesystem where `coreutils` is built by `nix-daemon`.
