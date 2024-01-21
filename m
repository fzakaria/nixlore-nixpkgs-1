From: "RobbieBuxton" <RobbieBuxton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dlib: use cuda and blas properly
Date: Sun, 21 Jan 2024 23:49:23 +0000
Message-ID: <279927.c1902808789@nixpkgs.nixlore.dev>
In-Reply-To: <279927@nixpkgs.nixlore.dev>
References: <279927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279927#issuecomment-1902808789
X-GitHub-Login: RobbieBuxton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> @SomeoneSerge am I right in reading into this [issue](https://github.com/NixOS/nixpkgs/issues/225912) that accessing the GPU in tests is not currently supported in nixpkgs ? Because `python311Packages.face-recognition` is trying to run GPU tests. Also seems like people are disabling the check [here](https://github.com/NixOS/nixpkgs/blob/d2003f2223cbb8cd95134e4a0541beea215c1073/pkgs/development/libraries/science/math/tiny-cuda-nn/default.nix#L85C1-L89C21) too?

Provided disabling tests for  `python311Packages.face-recognition` is acceptable, I think this is ready for review/merge.
