From: "httpdev" <httpdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `linuxKernel.packages.linux_6_15.nvidia_x11_latest_open`
Date: Sat, 14 Jun 2025 13:17:27 +0000
Message-ID: <411829.c2972759778@nixpkgs.nixlore.dev>
In-Reply-To: <411829@nixpkgs.nixlore.dev>
References: <411829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411829#issuecomment-2972759778
X-GitHub-Login: httpdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we mark this for backport to 25.05?

Please do, at the moment 25.05 just doesn't build with any of the included nvidia drivers out of the box. This should be a high priority fix.
