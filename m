From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel 6.x: Hardware Acceleration fails on Wayland on Electron apps and Chromium browsers
Date: Sun, 02 Mar 2025 16:27:42 +0000
Message-ID: <382612.c2692804214@nixpkgs.nixlore.dev>
In-Reply-To: <382612@nixpkgs.nixlore.dev>
References: <382612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382612#issuecomment-2692804214
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update on this issue:

This is still occurring on 6.13.5. I was not able to reproduce this on CachyOS, but one user has shared in an Electron issue that they are getting the same errors on Arch running Linux 6.13.5. 

This issue is not exclusive to packages from Nixpkgs, it occurs using Flatpak as well. This issue also only occurs when using the Wayland backend. Removing access to the Wayland socket from Flatpak apps makes them work normally.
