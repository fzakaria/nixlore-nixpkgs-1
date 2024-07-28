From: "Pizmovc" <Pizmovc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloudPackages: Update packages and add the new packages as well
Date: Sun, 28 Jul 2024 14:08:29 +0000
Message-ID: <328924.c2254532503@nixpkgs.nixlore.dev>
In-Reply-To: <328924@nixpkgs.nixlore.dev>
References: <328924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328924#issuecomment-2254532503
X-GitHub-Login: Pizmovc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did notice when rebasing on `master` that we [dropped the full path of the `nixpkgs` (pointing to the repo root).
](https://github.com/NixOS/nixpkgs/commit/0fde477b80d0686d821d728fe43a4a1b68d0438d#diff-67c8aa308dbca799e2e08ce93251e82fb0293a8c904b0988868da34d5325eebcL2)

This means that the script will now take whatever the `nixpkgs` the user has activated on the machine right? If so, wouldn't that tie the packages used in the `nix-shell` to the users machine leading to potential mismatches in the workings of the `generate.sh` script?
