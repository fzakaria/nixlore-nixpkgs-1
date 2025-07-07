From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] unnethack: 5.3.2 -> 6.0.14
Date: Mon, 07 Jul 2025 18:18:34 +0000
Message-ID: <423277.r2994896903@nixpkgs.nixlore.dev>
In-Reply-To: <423277@nixpkgs.nixlore.dev>
References: <423277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423277#pullrequestreview-2994896903
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. No need to worry about breaking changes, as this package has never built on 25.05 ([1](https://hydra.nixos.org/job/nixos/release-25.05/nixpkgs.unnethack.x86_64-linux/all) [2](https://hydra.nixos.org/job/nixos/release-25.05/nixpkgs.unnethack.aarch64-linux/all) [3](https://hydra.nixos.org/job/nixpkgs/nixpkgs-25.05-darwin/unnethack.x86_64-darwin/all) [4](https://hydra.nixos.org/job/nixpkgs/nixpkgs-25.05-darwin/unnethack.aarch64-darwin/all))

Reviewed-by: mdaniels5757 <mdaniels5757@users.noreply.github.com>
