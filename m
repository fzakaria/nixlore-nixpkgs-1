From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wayland Plasma 6 not working since rebuilding after NVIDIA driver update and flake update, says Xwayland has crashed
Date: Tue, 19 Nov 2024 06:34:54 +0000
Message-ID: <357152.c2484814768@nixpkgs.nixlore.dev>
In-Reply-To: <357152@nixpkgs.nixlore.dev>
References: <357152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357152#issuecomment-2484814768
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see you were on the 535 nvidia driver previously. By removing that override you switched to the 550 production branch.

Could you try the `nvidiaPackages.legacy_535` driver and see if that fixes your issue?

Otherwise have a look at your journal to see if there are errors logged when your system becomes unresponsive. The nvidia driver is rarely silent when it misbehaves.
