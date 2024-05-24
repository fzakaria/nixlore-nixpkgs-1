From: "LoganBarnett" <LoganBarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Fri, 24 May 2024 21:30:21 +0000
Message-ID: <268378.c2130388766@nixpkgs.nixlore.dev>
In-Reply-To: <268378@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#issuecomment-2130388766
X-GitHub-Login: LoganBarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is in a place that's ready for re-review, and assistance.  A rebase has been done that makes it current as of 2024-05-22.  I do have a few misc TODO items to handle, but nothing that keeps it working in its present state.

I have seen locally the same [problem listed in the build](https://github.com/NixOS/nixpkgs/actions/runs/9229338910/job/25395345174?pr=268378), and my only fix for it was to disable the man pages.  This seemed to start after the rebase was complete.  I don't know what caused it, and nothing about the error has given me leads to investigate.  The problem even manifested when I took out comfyui usage from my local configuration.  I've done some searching around and haven't found anyone else with the problem.

I'm currently using `pytorch-bin`, which is also causing a build failure.  Having comfyui pull in `pytorch-bin`  is probably not what we want as something the comfyui package declares.  I was once able to find a Nix + pytorch state-of-the-union post on Discourse a while back that really helped me out, but I can no longer find it and I don't even know if it's still current.  Some advice here on the best desired means of being able to use whatever variant of `pytorch` we want would be much appreciated.

While I am happy to continue working on this, I can't get any further without some guidance (aside from my unrelated TODO items).
