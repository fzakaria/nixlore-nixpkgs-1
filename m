From: "audishos" <audishos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graphics glitches in electron apps
Date: Mon, 25 Nov 2024 20:55:26 +0000
Message-ID: <332512.c2499014139@nixpkgs.nixlore.dev>
In-Reply-To: <332512@nixpkgs.nixlore.dev>
References: <332512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332512#issuecomment-2499014139
X-GitHub-Login: audishos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wait, I think it might just be a multiple GPU problem then. I don't have an iGPU, but I also have an RX 490. @audishos do you have an iGPU / extra GPU?

Yes. Intel iGPU that is unused.

> Assuming this is a desktop, this seems to be related to the second GPU being intel. In my case disabling intel iGPU from BIOS made the problem go away.

This fixed it for me! I had to explicitly change the GPU bios setting from auto to PCIE. Thank you @Lassebq ! this has been a pretty major annoyance and I'm glad to have it solved.
