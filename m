From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: 1.3.1 -> 1.3.3
Date: Fri, 17 Nov 2023 05:01:07 +0000
Message-ID: <267895.c1815751148@nixpkgs.nixlore.dev>
In-Reply-To: <267895@nixpkgs.nixlore.dev>
References: <267895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267895#issuecomment-1815751148
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have to say I have been pretty happy with bcachefs since switching to recent `linux-next` kernels.

When they get around to adding a scrub tool I will probably move all of my btrfs-raid0 data (ie stuff that can be restored easily if a drive fails) to bcachefs-erasurecoding.

`bcachefs data rereplicate` is so much faster than `btrfs balance` it's obscene.
