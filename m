From: "RobbieBuxton" <RobbieBuxton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dlib: use cuda and blas properly
Date: Tue, 16 Jan 2024 00:37:14 +0000
Message-ID: <279927.rc1452822355@nixpkgs.nixlore.dev>
In-Reply-To: <279927.rc1452815287@nixpkgs.nixlore.dev>
References: <279927@nixpkgs.nixlore.dev> <279927.rc1452815287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279927#discussion_r1452822355
X-GitHub-Login: RobbieBuxton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dlib/default.nix b/pkgs/development/libraries/dlib/default.nix

Thanks for the quick response I'll have a look at the `cuda_cudart` tomorrow, sounds exactly like what I need! So far I don't think I've actually had any problems with cmake detecting CUDA once it's building in the correct env (it does do this strange thing where it cant find it, unsets the flag and then finds it again, I noticed a similar thing happens with opencv's cmake build, still works fine tho). I am more than happy to update to `FindCUDAToolkit.cmake` though if the other is deprecated.
