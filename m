From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftpm2nix: fix prefetch regression by downgrading nix
Date: Sat, 23 Nov 2024 17:17:19 +0000
Message-ID: <358352.c2495546161@nixpkgs.nixlore.dev>
In-Reply-To: <358352@nixpkgs.nixlore.dev>
References: <358352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358352#issuecomment-2495546161
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2.19 is not supported by the Nix team, so this feels a bit iffy to me. Can we fix the issue in `swiftpm2nix` or Nix instead?
