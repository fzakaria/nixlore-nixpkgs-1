From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: make default value for codegenUnits configurable
Date: Mon, 24 Feb 2025 09:04:49 +0000
Message-ID: <383716.c2677793432@nixpkgs.nixlore.dev>
In-Reply-To: <383716@nixpkgs.nixlore.dev>
References: <383716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383716#issuecomment-2677793432
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also see https://discourse.nixos.org/t/crate2nix-setting-codegenunits-for-all-crates/53014/9 for some recent benchmarking.

I'm not entirely sure this is a great benchmark since it's just one crate which was hastily tested, and included still-experimental compiler flags
