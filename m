From: "RogerWeihrauch" <RogerWeihrauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtiofsd: Unable to find a satisfying virtiofsd when starting VM
Date: Fri, 28 Feb 2025 08:43:44 +0000
Message-ID: <347942.c2690060336@nixpkgs.nixlore.dev>
In-Reply-To: <347942@nixpkgs.nixlore.dev>
References: <347942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347942#issuecomment-2690060336
X-GitHub-Login: RogerWeihrauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all.
I ran into the same issue on Debian 12.
Following did solve my issue:
1) 09:42 28.02[debian@bigdeb:~] _0_ $> sudo apt search virtiofsd
librust-virtiofsd-dev/testing 1.13.0-5 amd64
  Virtio-fs vhost-user device daemon - Rust source code

virtiofsd/testing,now 1.13.0-5 amd64
  Virtio-fs vhost-user device daemon

09:43 28.02[debian@bigdeb:~] _0_ $>
2) sudo apt install virtiofsd
Regards,
Roger
