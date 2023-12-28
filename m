From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Systemd netboot
Date: Thu, 28 Dec 2023 19:01:35 +0000
Message-ID: <270611.c1871421106@nixpkgs.nixlore.dev>
In-Reply-To: <270611@nixpkgs.nixlore.dev>
References: <270611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270611#issuecomment-1871421106
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Adrian Vovk has pointed out](https://matrix.to/#/!dSbcUMUANnmRNVYdgW:matrix.org/$l4-Tj4WZ4ht9QSWdx_e9IbFXFW6xEW7JelO6wsrm9E0?via=matrix.org&via=fedora.im&via=mozilla.org) that if we mount the tmpfs under `/run`, it will be carried over from the initrd into the final system, which solves the config-switching problem. This sounds like a solid approach to me, and I'll be giving it a shot for my work on the ISO image.
