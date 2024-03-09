From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] llvmPackages_{12,13,14,15,16,17,git}.{libcxx,libcxxabi}: merge libcxxabi into libcxx
Date: Sat, 09 Mar 2024 01:22:33 +0000
Message-ID: <292043.r1925998046@nixpkgs.nixlore.dev>
In-Reply-To: <292043@nixpkgs.nixlore.dev>
References: <292043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292043#pullrequestreview-1925998046
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Whew. I looked through each of these `llvm` scripts and verified it was the same changes each time. I'm currently building the list of modified packages on aarch64-darwin.

This PR makes sense to me, and as evidenced by the deleted files, substantially cleans up the Nix package environment around libcxx.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
