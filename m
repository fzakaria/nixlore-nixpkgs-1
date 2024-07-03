From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add nixos/ly module and package update
Date: Wed, 03 Jul 2024 02:36:57 +0000
Message-ID: <297434.c2204941284@nixpkgs.nixlore.dev>
In-Reply-To: <297434@nixpkgs.nixlore.dev>
References: <297434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297434#issuecomment-2204941284
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a proper way to test this change? I am doing git cherry-pick on top of the unstable branch and using that nixpkgs commit but I couldn't get it working.
As of now the build is failing with the latest zig version, and before that when it used to compile it didn't show me ly but just the tty login shell.
I'll close this comment as outdated/resolved after a while.
