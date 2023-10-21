From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] uboot 2023.10, timeout handling, tests
Date: Sat, 21 Oct 2023 18:42:11 +0000
Message-ID: <261775.c1773891024@nixpkgs.nixlore.dev>
In-Reply-To: <261775@nixpkgs.nixlore.dev>
References: <261775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261775#issuecomment-1773891024
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Switched from `fetchpatch2` used in [6a12107](https://github.com/NixOS/nixpkgs/commit/6a12107f231b8936dc9c98a741922a3702015029) to `git format-patch` patch generated from the tree and added as file
> 
> Why? Also, I think there should be comments linking to the mailing list or patchwork.

Hmm, I've automatically added the second patch similar to the first one and then aligned the 3rd with these but I realize now, that we only need to keep downstream one as a file. I find it a bit easier to just work with git but if `fetchpath` is preferred (if only for nixpkgs size reason) I sure can switch both.
