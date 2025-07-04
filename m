From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [25.05] Alt+Arrow suddenly changes TTY
Date: Fri, 04 Jul 2025 13:26:18 +0000
Message-ID: <422331.c3036281072@nixpkgs.nixlore.dev>
In-Reply-To: <422331@nixpkgs.nixlore.dev>
References: <422331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422331#issuecomment-3036281072
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just updated my system and now `nixos-rebuild` even restarts the `display-manager`, which was reported in [issue linked above](https://github.com/NixOS/nixpkgs/issues/18158#issuecomment-243903858) - and this even fails because systemd fails to reload `ly`  - which is my display manager on this system, on the other system that has this issue that is reported here, I use sddm).

It seems to me that these two things seem to be linked somehow? 👀
