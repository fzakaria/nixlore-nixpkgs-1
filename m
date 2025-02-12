From: "ZAZPRO" <ZAZPRO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreeCAD v1.0.0 fails to start - segmentation fault
Date: Wed, 12 Feb 2025 09:20:09 +0000
Message-ID: <366299.c2653093371@nixpkgs.nixlore.dev>
In-Reply-To: <366299@nixpkgs.nixlore.dev>
References: <366299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366299#issuecomment-2653093371
X-GitHub-Login: ZAZPRO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have the same issue on my home pc with RTX 3080.

What I have noticed is that if you run FreeCAD/KiCAD with "strace" it doesn't segfault.
