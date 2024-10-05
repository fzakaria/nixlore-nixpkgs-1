From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.nvidia-ml-py: 12.555.43 -> 12.560.30
Date: Sat, 05 Oct 2024 22:41:48 +0000
Message-ID: <346660.c2395216879@nixpkgs.nixlore.dev>
In-Reply-To: <346660@nixpkgs.nixlore.dev>
References: <346660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346660#issuecomment-2395216879
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  it's currently not buildable from the darwin builders...

I was able to build on aarch64-darwin without any trouble (in a sandbox). I also tested changing it to a source build (from Github) and it worked fine. It even passes nixpkgs-review. 

On the other hand, nothing in nixpkgs seems to use it, the source repo is sorely neglected, and there is no maintainer on our end, so I decided to not check in the source-driven build.
