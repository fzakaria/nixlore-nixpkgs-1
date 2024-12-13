From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/etc-overlay: make the etc overlay compatible with nixos-enter and nixos-install
Date: Fri, 13 Dec 2024 23:32:12 +0000
Message-ID: <364239.c2542546751@nixpkgs.nixlore.dev>
In-Reply-To: <364239@nixpkgs.nixlore.dev>
References: <364239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364239#issuecomment-2542546751
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It works, it doesn't set my password because it doesn't have access to secrets. Thank you!

Ok, so /etc/passwd is actually correctly put in place? It's a weird error, "cannot determine your user name", it sounds as if there is no entry in /etc/passwd for the uid.
