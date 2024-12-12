From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/etc-overlay: make the etc overlay compatible with nixos-enter and nixos-install
Date: Thu, 12 Dec 2024 09:16:17 +0000
Message-ID: <364239.c2538304682@nixpkgs.nixlore.dev>
In-Reply-To: <364239@nixpkgs.nixlore.dev>
References: <364239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364239#issuecomment-2538304682
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a commit to always create the metadata mountpoints in /run. Could you give this another try?
