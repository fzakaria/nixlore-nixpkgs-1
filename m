From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: fix potential null value in versionOlder check
Date: Mon, 29 Jul 2024 00:25:44 +0000
Message-ID: <330748.r2203645378@nixpkgs.nixlore.dev>
In-Reply-To: <330748@nixpkgs.nixlore.dev>
References: <330748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330748#pullrequestreview-2203645378
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

shouldn't this be changed in other places like [this](https://github.com/NixOS/nixpkgs/blob/22ba2abfc83bab8dd065fab84b06514e6e2237bd/nixos/modules/hardware/video/nvidia.nix#L330) assertion?
