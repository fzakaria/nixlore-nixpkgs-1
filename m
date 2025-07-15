From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-pgrx_0_12_0_alpha_1: 0.12.0-alpha.1 -> 0.15.0
Date: Tue, 15 Jul 2025 11:46:22 +0000
Message-ID: <425316.c3073290352@nixpkgs.nixlore.dev>
In-Reply-To: <425316@nixpkgs.nixlore.dev>
References: <425316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425316#issuecomment-3073290352
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case you aren't aware already, there is in principle a list of things to skip: https://github.com/nix-community/nixpkgs-update/blob/main/src/Skiplist.hs

The problem is that we'd need to implement some regex match on attr paths since I don't think it's sustainable to maintain the list of all avaialable versions in both nixpkgs and this skiplist.
