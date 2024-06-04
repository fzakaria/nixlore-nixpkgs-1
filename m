From: "TheGoudaMan" <TheGoudaMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: asusctl: Unknown interface 'org.asuslinux.Platform, possibly mismatching version of asusd service
Date: Tue, 04 Jun 2024 14:22:15 +0000
Message-ID: <316538.c2147669218@nixpkgs.nixlore.dev>
In-Reply-To: <316538@nixpkgs.nixlore.dev>
References: <316538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316538#issuecomment-2147669218
X-GitHub-Login: TheGoudaMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got this issue resolved - apparently channel version 24.05 got released just after a day I installed nixos, which was unexpected, and system was using asusd from 23.11 channel which didn't had a "package" attribute and it got me really confused.

If by chance someone facing same issue I described above - make sure you're using at least channel v24.05
