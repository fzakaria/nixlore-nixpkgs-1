From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: don't try to use non-existent rust-lld
Date: Mon, 20 May 2024 20:35:27 +0000
Message-ID: <312641.r2066999278@nixpkgs.nixlore.dev>
In-Reply-To: <312641@nixpkgs.nixlore.dev>
References: <312641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312641#pullrequestreview-2066999278
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`NIXPKGS_ALLOW_UNFREE=1 nom build --impure github:nixos/nixpkgs/refs/pull/312641/head#{pagefind,polkadot,rerun,surrealist,tetrio-desktop,lldap,teleport}` succeeds on x86_64-linux

Reviewed-by: pbsds <pbsds@users.noreply.github.com>
