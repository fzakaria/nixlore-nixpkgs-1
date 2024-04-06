From: "wr7" <wr7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glsl_analyzer: init at 1.4.5
Date: Sat, 06 Apr 2024 16:01:50 +0000
Message-ID: <295076.c2041125638@nixpkgs.nixlore.dev>
In-Reply-To: <295076@nixpkgs.nixlore.dev>
References: <295076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295076#issuecomment-2041125638
X-GitHub-Login: wr7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It seems that the Darwin build failed with error: unable to create compilation: DarwinSdkNotFound. This seems like an issue with upstream Zig. The only reference that I could find to this is [ziglang/zig#10217 (comment)](https://github.com/ziglang/zig/issues/10217#issuecomment-1858840393). I'm just going to add Darwin as a badPlatform.
> 
> Zig in nixpkgs fails to build on aarch64-darwin with exactly that error when the sandbox is enabled. I found this locally in an unrelated setting and disabling the sandbox fixed it.

So is there any way to fix this for the package? I got that error from OFBorg. I would assume that the Hydra would have the same error when building the package for Darwin.
