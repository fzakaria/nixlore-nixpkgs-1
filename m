From: "matshch" <matshch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot: 2023.07.02 -> 2024.01
Date: Sun, 03 Mar 2024 14:29:23 +0000
Message-ID: <292757.r1912998346@nixpkgs.nixlore.dev>
In-Reply-To: <292757@nixpkgs.nixlore.dev>
References: <292757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292757#pullrequestreview-1912998346
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR triggers a mass rebuild (all Linux kernels for some reason), consider changing target branch to `staging` (using instructions at https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging to not ping a lot of people).

Also, rename your commit and PR to `uboot: 2023.07.02 -> 2024.01` to fit commit conventions (https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions).
