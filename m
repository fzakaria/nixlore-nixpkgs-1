From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.safe-coloured-text-layout: remove pin to 0.0.0.0
Date: Sat, 30 Mar 2024 10:47:01 +0000
Message-ID: <300184.c2028009906@nixpkgs.nixlore.dev>
In-Reply-To: <300184@nixpkgs.nixlore.dev>
References: <300184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300184#issuecomment-2028009906
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All the files changed here are auto-generated. What you want to do is wait for the next Hackage bump, and then add something like `safe-coloured-text-layout = self.safe-coloured-text-layout_0_1_0_0;` to `configuration-common.nix`, and remove `safe-coloured-text-layout` from `broken.yaml`.
