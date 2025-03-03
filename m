From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel 6.x: Hardware Acceleration fails on Wayland on Electron apps and Chromium browsers
Date: Mon, 03 Mar 2025 20:46:54 +0000
Message-ID: <382612.c2695498986@nixpkgs.nixlore.dev>
In-Reply-To: <382612@nixpkgs.nixlore.dev>
References: <382612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382612#issuecomment-2695498986
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So according to the Chromium issue tracker, this bug/feature has been backported to 6.13.1 and 6.12.13 kernels.

Let's track it for now, this needs a fix from upstream Chromium, which will eventually land on Electron too.

FWIW, I just noticed I can reproduce this too, after upgrading to 6.13.4 :(

![Image](https://github.com/user-attachments/assets/3774d710-8496-4731-b1c1-625f6520b5ce)
