From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: depthai-core
Date: Sat, 29 Mar 2025 18:49:00 +0000
Message-ID: <292618.c2764068381@nixpkgs.nixlore.dev>
In-Reply-To: <292618@nixpkgs.nixlore.dev>
References: <292618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292618#issuecomment-2764068381
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi guys,

here's packaged `depthai-core` the `3.0.0alpha14` as a flake.

https://github.com/phodina/depthai-nix/tree/master

Attempting to upstream the dependencies first, then look at the `depthai-core` for some refactoring though first addressing the issues like Hunter and dependencies downloaded during build. So will submit PRs/Issues on the project repo.

There are some optional dependencies such as `basalt` and `rtabmap` - initial definition is done but there are some build issues. Also appears the normal Release is not done with the CMake options enabled.

If necessary I can also package the older version, though you can you the `v3` with both the RVC2 and RVC4 platforms. 

So far works for me.

Note, I also work at Luxonis :-)
