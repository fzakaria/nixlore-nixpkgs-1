From: "rwolfson" <rwolfson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: 4.7.0.4312 -> 2024.8.5191
Date: Fri, 27 Dec 2024 23:41:08 +0000
Message-ID: <344875.c2564094599@nixpkgs.nixlore.dev>
In-Reply-To: <344875@nixpkgs.nixlore.dev>
References: <344875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344875#issuecomment-2564094599
X-GitHub-Login: rwolfson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was poking at this a bit more recently and I found out that it's not looking for `/etc/lsb-release`, but calling the `lsb_release` executable instead. This could of course be something else from the "file not found" you're seeing, but also worth a check.

I also was able to get the new Ubuntu Focal client working on Arch, and connect to both PCOIP and DCV Workspaces. PR for that -> https://github.com/jthomaschewski/pkgbuilds/pull/3
