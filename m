From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux kernels after 6_9 have a performance regression in AMD gpu in some apps
Date: Sat, 24 Aug 2024 13:48:42 +0000
Message-ID: <336713.c2308401573@nixpkgs.nixlore.dev>
In-Reply-To: <336713@nixpkgs.nixlore.dev>
References: <336713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336713#issuecomment-2308401573
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do not add new kernel packages to expose single patches, nor do we provide EOL kernels in Nixpkgs.

We can backport the patch to get it out to users a bit quicker than waiting for a kernel update, but only once we're confident it will actually end up upstream, so we don't end up stuck keeping a non-upstreamable patch around forever.  It's still a bit early for that — as of [yesterday](https://lore.kernel.org/all/20240823133612.719681-1-alexander.deucher@amd.com/) it's still under discussion.
