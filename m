From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel 6.x: Hardware Acceleration fails on Wayland on Electron apps and Chromium browsers
Date: Tue, 18 Mar 2025 19:57:16 +0000
Message-ID: <382612.c2734556441@nixpkgs.nixlore.dev>
In-Reply-To: <382612@nixpkgs.nixlore.dev>
References: <382612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382612#issuecomment-2734556441
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is related to multiple GPU systems. Disabling integrated graphics seems to be a decent workaround, if you don't need them.

According to the chromium bug tracker the patch for this issue will make it to chromium canary today. I assume it will take some time before the patch reaches electron, and that old electron versions probably won't use it.
