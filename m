From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: deprecate texlive.combine and other improvements for 24.11
Date: Sat, 18 May 2024 11:10:08 +0000
Message-ID: <302339.c2118782007@nixpkgs.nixlore.dev>
In-Reply-To: <302339@nixpkgs.nixlore.dev>
References: <302339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302339#issuecomment-2118782007
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So we won't deprecate `texlive.combine` in 24.05 after all, I started the work too late. But I have the pieces ready to go ahead right after the branch off so we should be good for 24.11.

I might also have some acceptable ideas for merging binaries & packages in a single (overrideable!) scope. That is basically a complete rewrite of the build system, though. I'll put up a separate repo once it looks plausible.
