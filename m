From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flowtime: remove unused dependencies
Date: Thu, 21 Dec 2023 22:16:54 +0000
Message-ID: <272124.c1866999249@nixpkgs.nixlore.dev>
In-Reply-To: <272124@nixpkgs.nixlore.dev>
References: <272124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272124#issuecomment-1866999249
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Was this PR tested? I am getting the following error when launching flowtime:
> 
> ```
> (flowtime:174544): GStreamer-Play-ERROR **: 20:56:06.881: GstPlay: 'playbin' element not found, please check your setup
> fish: Job 1, 'flowtime' terminated by signal SIGTRAP (Trace or breakpoint trap)
> ```
> 
> Swapping to flowtime at [0c6d8c7](https://github.com/NixOS/nixpkgs/commit/0c6d8c783336a59f4c59d4a6daed6ab269c4b361) (before this PR) I can launch without any issues.

I'm sorry, I don't know what happened. I created a PR with the fix, reverting the gstreamer part and also adding a missing dependency.

Edit: [this comment](https://github.com/NixOS/nixpkgs/pull/275906#issuecomment-1867039654) explains the possible reason of this not being caught in this PR.
