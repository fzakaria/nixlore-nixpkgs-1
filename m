From: "randormi" <randormi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vintagestory: 1.20.4 -> 1.20.5
Date: Wed, 19 Mar 2025 23:40:36 +0000
Message-ID: <391401.c2738526719@nixpkgs.nixlore.dev>
In-Reply-To: <391401@nixpkgs.nixlore.dev>
References: <391401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391401#issuecomment-2738526719
X-GitHub-Login: randormi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vintagestory requires .NET 7 runtime, that would be why it is saying broken and skipped most likely.

After running `NIXPKGS_ALLOW_UNFREE=1 NIXPKGS_ALLOW_INSECURE=1 nix-build -A vintagestory` it'll build and run fine.
