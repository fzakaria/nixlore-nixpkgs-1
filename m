From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] make-initrd: use closureInfo again
Date: Thu, 23 Jan 2025 15:50:11 +0000
Message-ID: <372931.c2610175207@nixpkgs.nixlore.dev>
In-Reply-To: <372931@nixpkgs.nixlore.dev>
References: <372931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372931#issuecomment-2610175207
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also when testing, make sure the `initrd` you are building actually uses this code path and not `make-initrd-ng`, as e.g. systems with `boot.initrd.systemd.enable = true`.
