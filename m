From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prusa-slicer: 2.9.0 -> 2.9.1
Date: Mon, 14 Apr 2025 20:05:18 +0000
Message-ID: <390476.c2802861697@nixpkgs.nixlore.dev>
In-Reply-To: <390476@nixpkgs.nixlore.dev>
References: <390476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390476#issuecomment-2802861697
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like also worth rebasing on top of
> 
> #398405

You could honestly just cherry-pick that single commit into here - PrusaSlicer does not use the webRTC functionality of webkitgtk, making the libsoup_2_4/libsoup_3 collision not problematic. I added that commit in the wx update PR because that would have otherwise broken prusa-slicer, and i do not want the frustrated comments at my local hackerspace full of 3d-printing people using nixos. If you cherry-pick that commit into here, i'll drop it over there, that is not a problem.

Basing this on the other PR is a bad idea imo, the libsoup replacement is a project that will take a bit to finish and then needs to make its way through staging cycles.
