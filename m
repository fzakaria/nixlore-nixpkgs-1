From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pkgs/top-level/config.nix: add selinux support
Date: Mon, 07 Apr 2025 15:46:03 +0000
Message-ID: <396168.c2783819700@nixpkgs.nixlore.dev>
In-Reply-To: <396168@nixpkgs.nixlore.dev>
References: <396168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396168#issuecomment-2783819700
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Talking as the maintainer of a changed package here (sure, this is a draft, but it was made by hexa): I do think it's good that SELinux gets explored with a fresh point of view. However, given that it seems not entirely clear if this is even feasible to on NixOS (from what I understand after skimming through this thread), I think it's a bit much to ask from maintainers to provide QA (each additional option has a cost) for stuff, they can't reasonably test.

From that perspective, I'd also prefer delaying this until we know that SELinux on NixOS is a reasonable thing to do and support for it exists.
