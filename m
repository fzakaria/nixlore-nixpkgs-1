From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rocmPackages: 5.7.0 -> 5.7.1
Date: Tue, 17 Oct 2023 08:23:53 +0000
Message-ID: <261578.c1765916990@nixpkgs.nixlore.dev>
In-Reply-To: <261578@nixpkgs.nixlore.dev>
References: <261578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261578#issuecomment-1765916990
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The gentoo guys are/were talking about [replacing ``rocprofiler``](https://wiki.gentoo.org/wiki/Rocprofiler#Performance_Counters) with [radeon_compute_profiler](https://github.com/GPUOpen-Tools/radeon_compute_profiler), which apparently has deprecated ``rocprofiler``, despite ``rocprofiler`` having more recent commits.
In the meantime, in another PR, I'll see what I can do about a patch for ``rocprofiler``, so we can at least by default not have to include ``hsa-amd-aqlprofile``.
