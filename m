From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rav1e: 0.7.0 -> 0.7.1
Date: Mon, 22 Jan 2024 07:51:09 +0000
Message-ID: <280515.c1903431476@nixpkgs.nixlore.dev>
In-Reply-To: <280515@nixpkgs.nixlore.dev>
References: <280515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280515#issuecomment-1903431476
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After update from 0.6.6, the package fails on x86_64-darwin &ndash; and it would become a blocker for `nixpkgs-unstable`
https://hydra.nixos.org/job/nixpkgs/staging-next/rav1e.x86_64-darwin

/cc @risicle (the update in PR #277855)
/cc staging-next PR #281828
