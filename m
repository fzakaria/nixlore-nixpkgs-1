From: "hannes-hochreiner" <hannes-hochreiner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libpng
Date: Sun, 04 Feb 2024 11:01:19 +0000
Message-ID: <278130.c1925702570@nixpkgs.nixlore.dev>
In-Reply-To: <278130@nixpkgs.nixlore.dev>
References: <278130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278130#issuecomment-1925702570
X-GitHub-Login: hannes-hochreiner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With "solved" I meant that it solved my immediate problem of getting the library to build. I did not do a full root cause analysis for want of time and ability. So, I am happy to call it a workaround.

For context: my aim was to prepare an SD-card image. The build failed reproducibly due to the issue described in the ticket. Other packages in the same format presumably built without an issue. This led me to believe that the toolchain is not the problem. Hence, I tried with a different package format and it worked. My hope is that it would also work for other people, which we may be able to judge by future comments/reactions in this thread.

I have since downloaded the source package in xz format and tested it with "xz -t" with no issues coming up. I also tried to unpack it on the desktop, which worked just fine. So, it might still be a toolchain problem or some issue that only comes up with certain packages.

Your report that it sometimes works for you and sometimes not without changing anything worries me. I am working with Nix and NixOS mainly for its reproducibility. Unreproducible results in building the package would warrant their own bug report from my point of view, unless they are for well understood reasons. However, I do not see this behavior in the environments I have tested.

Anyways, thank you for your work as maintainer!
