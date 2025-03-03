From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel 6.x: Hardware Acceleration fails on Wayland on Electron apps and Chromium browsers
Date: Mon, 03 Mar 2025 17:17:11 +0000
Message-ID: <382612.c2695059719@nixpkgs.nixlore.dev>
In-Reply-To: <382612@nixpkgs.nixlore.dev>
References: <382612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382612#issuecomment-2695059719
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the relevant chromium bug:
https://issues.chromium.org/issues/396434686

The breaking change was backported to recent 6.12 and 6.13 kernels.
