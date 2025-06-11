From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxKernel.kernels.linux_zen: 6.14.9-zen1 -> 6.15.2-zen1, linuxKernel.kernels.linux_lqx: 6.14.9-lqx1 -> 6.14.11-lqx1
Date: Wed, 11 Jun 2025 23:06:25 +0000
Message-ID: <415724.c2964505723@nixpkgs.nixlore.dev>
In-Reply-To: <415724@nixpkgs.nixlore.dev>
References: <415724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415724#issuecomment-2964505723
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we should push for this PR to be merged (zen 6.15.2) as it fixes this quite widespread issue: <https://gitlab.freedesktop.org/drm/amd/-/issues/4238>

TLDR: random lockups with amdgpu on 6.14.7-6.15.1, also on LTS. Currently 4 separate people I know are facing the issue.
