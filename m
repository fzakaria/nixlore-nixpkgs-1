From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Clean up cross bootstrapping, take 2
Date: Thu, 05 Sep 2024 05:31:58 +0000
Message-ID: <321525.r2281077151@nixpkgs.nixlore.dev>
In-Reply-To: <321525@nixpkgs.nixlore.dev>
References: <321525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321525#pullrequestreview-2281077151
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

All right, building the normal things appears to work. Building strange things like `nix-build pkgs/top-level/release-cross.nix -A riscv64.rustc` gets substantially further than it does on master.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
