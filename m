From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: 2.18 -> 2.22
Date: Thu, 30 May 2024 14:53:34 +0000
Message-ID: <315262.c2139798641@nixpkgs.nixlore.dev>
In-Reply-To: <315262@nixpkgs.nixlore.dev>
References: <315262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315262#issuecomment-2139798641
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could also set up a small Hydra jobset for testing Nix upgrades, similar to `release-small.nix`. That jobset could include any reverse dependencies about whose breakage we might want to be notified, like `devenv`.
