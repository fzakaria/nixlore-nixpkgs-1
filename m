From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: box86
Date: Mon, 29 Jul 2024 10:37:23 +0000
Message-ID: <330750.c2255582961@nixpkgs.nixlore.dev>
In-Reply-To: <330750@nixpkgs.nixlore.dev>
References: <330750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330750#issuecomment-2255582961
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You don't need armv7 machines for that, just userland that can be ran by aarch64, there's a PR here https://github.com/NixOS/nixpkgs/pull/318623

I've been trying to run CS:S dedicated server using it few months ago, box86 worked, can't say that abt CS:S tho, there were warnings about some unimplemented stuff :p

You just crossbuild things for i686 linux and you can then refer to pkgs.box86 in a module
