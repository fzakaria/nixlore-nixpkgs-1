From: "srounce" <srounce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gmsh
Date: Fri, 03 Jan 2025 01:57:54 +0000
Message-ID: <370244.c2568602579@nixpkgs.nixlore.dev>
In-Reply-To: <370244@nixpkgs.nixlore.dev>
References: <370244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370244#issuecomment-2568602579
X-GitHub-Login: srounce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pingponghero12 Name checks out. Great detective work!

It seems the latest tag (`4.13.1`) which Nixpkgs is using was published 1 month before that patch was produced and there has not been a release since `4.13.1`. I was able to successfully build it with that commit added to the patches list, and have added a PR which adds this to fix the build.

Thanks again
