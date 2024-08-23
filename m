From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svt-av1: 2.1.2 -> 2.2.0
Date: Fri, 23 Aug 2024 16:31:55 +0000
Message-ID: <336564.r2257635660@nixpkgs.nixlore.dev>
In-Reply-To: <336564@nixpkgs.nixlore.dev>
References: <336564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336564#pullrequestreview-2257635660
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for updating the pr, the changes now look good to me, and I tested that they work by encoding a video in FFmpeg with it and playing the resulting video.

Just one issue, that I overlooked in my previous review is that this should be targeting staging, could you please rebase the changes onto it, while follow the instructions from https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging carefully.
Thanks!
