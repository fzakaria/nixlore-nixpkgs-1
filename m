From: "minor1o" <minor1o@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Orca slicer not working
Date: Sun, 09 Mar 2025 06:21:10 +0000
Message-ID: <345590.c2708693775@nixpkgs.nixlore.dev>
In-Reply-To: <345590@nixpkgs.nixlore.dev>
References: <345590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345590#issuecomment-2708693775
X-GitHub-Login: minor1o
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have the same error running nix-alien or without. When I add a network printer the program crashes unfortunately

Well, that's not the main problem in my particular issue, as it was discussed either here, or in other orca-slicer issues.
Long story short, the workaround is to set ip address of printer with moonraker port `<ip_addr>:<moonraker_port>`.
This will leave you with one useless tab (moonraker's page instead of mainsail/fluidd), but at least you will be able to interact with printer and slicer would not crash.

My main problem now is low pefrormance of rednering in orca-slicer, because it takes a lot of time and effort for cpu instead of using gpu (nvidia-smi works, so system finds gpu).
