From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel 6.x: Hardware Acceleration fails on Wayland on Electron apps and Chromium browsers
Date: Thu, 20 Feb 2025 18:41:22 +0000
Message-ID: <382612.c2672371457@nixpkgs.nixlore.dev>
In-Reply-To: <382612@nixpkgs.nixlore.dev>
References: <382612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382612#issuecomment-2672371457
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like I must have made a mistake or had some kind of fluke while testing. This issue is actually occuring for electron versions prior to 34, including at least 33 and 32, confirmed with Legcord and Zulip, my bad.

I have confirmed the issue occurs when using both electron-bin and source.
