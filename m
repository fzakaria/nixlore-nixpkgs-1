From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages_latest.rust-out-of-tree-module: 0-unstable-2023-08-29 -> 0-unstable-2024-05-06
Date: Mon, 17 Jun 2024 20:34:43 +0000
Message-ID: <320249.c2174375166@nixpkgs.nixlore.dev>
In-Reply-To: <320249@nixpkgs.nixlore.dev>
References: <320249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320249#issuecomment-2174375166
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would merge this as soon as linux_latest is 6.10. There are not a lot of reasons to use older kernels for Rust development until the Rust support in the kernel is more complete.
