From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] nixos/nvidia: load `nvidia-uvm` kernel module via `softdep`
Date: Thu, 23 Nov 2023 18:18:40 +0000
Message-ID: <269367.c1824798683@nixpkgs.nixlore.dev>
In-Reply-To: <269367@nixpkgs.nixlore.dev>
References: <269367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269367#issuecomment-1824798683
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt Thank you for pointing out that. I just created #269473 with `git cherry-pick -x`.
