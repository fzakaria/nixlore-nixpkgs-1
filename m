From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel 6.x: Hardware Acceleration fails on Wayland on Electron apps and Chromium browsers
Date: Sun, 16 Feb 2025 20:58:08 +0000
Message-ID: <382612.c2661614961@nixpkgs.nixlore.dev>
In-Reply-To: <382612@nixpkgs.nixlore.dev>
References: <382612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382612#issuecomment-2661614961
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think I can reproduce this with VSCode too, though I am on 6.13, not sure if this is a kernel bug though (probably a driver incompatibility with the new electron).

It does occur for me on 6.13 as well. I'm assuming some recent Electron bug. Mind sharing what GPU you have?
