From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: skypeforlinux
Date: Fri, 07 Feb 2025 08:56:51 +0000
Message-ID: <378010.c2642299676@nixpkgs.nixlore.dev>
In-Reply-To: <378010@nixpkgs.nixlore.dev>
References: <378010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378010#issuecomment-2642299676
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce this, `skypeforlinux` builds without any issue for me.

This doesn't seem like an issue of this package, `chmod: changing permissions of '/nix/store/...': Invalid argument` suggests some issue of the OS or nix installation (see #311638).  Can you locally build other packages without issues?
