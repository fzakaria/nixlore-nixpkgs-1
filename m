From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lapce: 0.2.8 -> 0.3.1
Date: Thu, 07 Dec 2023 20:15:48 +0000
Message-ID: <264957.c1846045383@nixpkgs.nixlore.dev>
In-Reply-To: <264957@nixpkgs.nixlore.dev>
References: <264957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264957#issuecomment-1846045383
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

X11 Nvidia drivers on nixos 23.11
Lapce builds, but hangs on launch with one core pinned at 100% usage.
I can probably debug more tomorrow.
Edit: Additionally does not work in Weston inside X11.
After trying in weston on another TTY today, it just silently fails.
