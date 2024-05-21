From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git: update to 19.0.0-unstable-2024-06-12
Date: Tue, 21 May 2024 21:11:42 +0000
Message-ID: <304141.c2123449536@nixpkgs.nixlore.dev>
In-Reply-To: <304141@nixpkgs.nixlore.dev>
References: <304141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304141#issuecomment-2123449536
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > It appears that `libcxx` fails to build.
> > 
> > 
> > Yeah, I noticed that as well when I got the chance to try building this morning. Not sure why it broke, I'll take a look at it later today when I have time.
> 
> I have no idea about the build internals of `LLVM`, but the issue could _possibly_ be due to [this commit](https://github.com/llvm/llvm-project/commit/3c4b673af05f53e8a4d1a382b5c86367ea512c9e).

I don't think that would cause this issue since that was committed on April 11th. This PR was created on April 14th and built in that revision without this error. It's something more recent.
