From: "mradalbert" <mradalbert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11-565.77-6.13
Date: Wed, 05 Feb 2025 17:34:33 +0000
Message-ID: <375730.c2637588040@nixpkgs.nixlore.dev>
In-Reply-To: <375730@nixpkgs.nixlore.dev>
References: <375730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375730#issuecomment-2637588040
X-GitHub-Login: mradalbert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

570.86.16 is a beta. Maybe https://github.com/NixOS/nixpkgs/pull/375838 should be backported to 24.11? nixos-24.11 with `nvidiaPackages.latest` and `linuxPackages_latest` fails to build for quite some time
