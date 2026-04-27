From: "LeftyDextrous" <LeftyDextrous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openldap: test failure on darwin x86_64
Date: Mon, 27 Apr 2026 19:48:50 +0000
Message-ID: <372569.c4329980728@nixpkgs.nixlore.dev>
In-Reply-To: <372569@nixpkgs.nixlore.dev>
References: <372569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372569#issuecomment-4329980728
X-GitHub-Login: LeftyDextrous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, this issue is also happening on my system, which is an old Dell machine running NixOS. Same errors and everything. I run sudo nixos-rebuild switch and it fails while trying to build openldap. I don't know what I plan to do from here, but I thought I might pitch in that this isn't a MacOS-exclusive issue.
