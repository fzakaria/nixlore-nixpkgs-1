From: "DerRockWolf" <DerRockWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix expandOnBoot=false and rigid path to nix-path-registration
Date: Mon, 23 Sep 2024 12:44:05 +0000
Message-ID: <341071.c2368110357@nixpkgs.nixlore.dev>
In-Reply-To: <341071@nixpkgs.nixlore.dev>
References: <341071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341071#issuecomment-2368110357
X-GitHub-Login: DerRockWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Huh? I thought we had agreed not to do it this way, and instead document it.

From what I can tell the issue is only partially related to impermanence.
The `/nix-path-registration` file needs to be loaded into the nix store regardless. That currently does not happen when `expandOnBoot` is false.
