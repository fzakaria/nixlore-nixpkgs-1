From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: fix potential null value in versionOlder check
Date: Mon, 29 Jul 2024 00:33:22 +0000
Message-ID: <330748.c2254735129@nixpkgs.nixlore.dev>
In-Reply-To: <330748@nixpkgs.nixlore.dev>
References: <330748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330748#issuecomment-2254735129
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The whole config block is guarded by a `mkIf (nvidia_x11 != null)`, so that check is fine.
