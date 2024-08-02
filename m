From: "pengiie" <pengiie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graphical freeze on boot
Date: Fri, 02 Aug 2024 22:36:37 +0000
Message-ID: <328972.c2266221280@nixpkgs.nixlore.dev>
In-Reply-To: <328972@nixpkgs.nixlore.dev>
References: <328972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328972#issuecomment-2266221280
X-GitHub-Login: pengiie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also encountered the same issue where my computer finishes booting, but the screen stays frozen before it reaches the TTY login. I also cannot switch TTYs.

I'm on a desktop GTX 1070 with my main monitor connected with DP and the second one HDMI. The workaround mentioned here to use the old behavior does fix the issue for me. The before and after of journalctl matches the same output as the original post, I'm using Nvidia drivers `555.58.02`.
