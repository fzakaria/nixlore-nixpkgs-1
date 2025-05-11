From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/stage-2-init: support nosuid/nodev mount options for /nix/store
Date: Sun, 11 May 2025 22:25:50 +0000
Message-ID: <406184.c2870249304@nixpkgs.nixlore.dev>
In-Reply-To: <406184@nixpkgs.nixlore.dev>
References: <406184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406184#issuecomment-2870249304
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you thank you! This still needs:
- [x] better doc, i don't like the current documentation
- [x] better explanation of the default
- [x] better application of the default (dumping that at the bottom of the file is a bit ugly)
- [x] (optional) deprecation of `readOnlyNixStore` in favour of adding options to the list?
- [x] nixos tests (at least confirming the mount options, ideally also trying to create/run nosuid binaries in the store)
