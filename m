From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mounting /run/etc-metadata fails with overlay based `/etc`
Date: Mon, 27 Jan 2025 09:44:13 +0000
Message-ID: <340511.c2615272880@nixpkgs.nixlore.dev>
In-Reply-To: <340511@nixpkgs.nixlore.dev>
References: <340511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340511#issuecomment-2615272880
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this still an issue with an up-to-date nixos-unstable?

Several small improvements have been made to the etc-overlay code over the past months.
I am also running several systems with root-on-tmpfs, systemd-initrd, and etc-overlay, and I haven't encountered this issue.
