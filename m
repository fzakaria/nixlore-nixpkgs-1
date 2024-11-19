From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wayland Plasma 6 not working since rebuilding after NVIDIA driver update and flake update, says Xwayland has crashed
Date: Tue, 19 Nov 2024 20:18:49 +0000
Message-ID: <357152.c2486668290@nixpkgs.nixlore.dev>
In-Reply-To: <357152@nixpkgs.nixlore.dev>
References: <357152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357152#issuecomment-2486668290
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it normal that it gets into mesa on a system using proprietary NVIDIA driver in first place?

I suspect the primary driver is the amd driver, and the breakage is the mesa upgrade, not the nvidia driver (this time).
