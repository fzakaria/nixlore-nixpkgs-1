From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-desktop: fix darwin build
Date: Wed, 11 Jun 2025 16:39:03 +0000
Message-ID: <415823.c2963499885@nixpkgs.nixlore.dev>
In-Reply-To: <415823@nixpkgs.nixlore.dev>
References: <415823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415823#issuecomment-2963499885
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Happy to see it helped. You could do something like `nix run github:dtomvan/nixpkgs/dtomvan/push-zypzvrwlmlrm#telegram-desktop` to fetch and use it only once without rebuilding nixos.
