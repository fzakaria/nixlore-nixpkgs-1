From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] pythonPackages.customtkinter: init at 5.2.2
Date: Mon, 20 May 2024 21:39:20 +0000
Message-ID: <310549.c2121255533@nixpkgs.nixlore.dev>
In-Reply-To: <310549@nixpkgs.nixlore.dev>
References: <310549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310549#issuecomment-2121255533
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm that's weird I was able to build #306344 without issues, not sure why the build is failing in the backport?

Result of `nixpkgs-review pr 306344` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- python311Packages.customtkinter
- python311Packages.customtkinter.dist
- python312Packages.customtkinter
- python312Packages.customtkinter.dist
