From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pystemd: No longer broken on aarch64-linux
Date: Fri, 26 Apr 2024 09:57:32 +0000
Message-ID: <306910.c2079046911@nixpkgs.nixlore.dev>
In-Reply-To: <306910@nixpkgs.nixlore.dev>
References: <306910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306910#issuecomment-2079046911
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If systemd does ever support building on Darwin (unlikely of course, but in principle), then this package _should_ work as-is. I do not think it would be appropriate to inherit platforms from any dependency in particular - why just systemd? Why not `lxml` or `pkg-config`?

Tooling should be built with the expectation that dependencies may not be supported in mind, and it is - OfBorg correctly decided to skip the build.

Is this sort of pattern common in Nixpkgs?
