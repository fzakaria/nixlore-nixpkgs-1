From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Phantom display on Plasma 6.1 Wayland on Nvidia
Date: Tue, 25 Jun 2024 02:43:40 +0000
Message-ID: <321603.c2187846953@nixpkgs.nixlore.dev>
In-Reply-To: <321603@nixpkgs.nixlore.dev>
References: <321603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321603#issuecomment-2187846953
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `hardware.nvidia.open = false;` made no difference, but purely out of frustration, I shook the mouse and happened to hit a corner set to show the overview.  I then tried bringing up the launcher to open the display settings, and I saw this.
![Screenshot_20240625_095705](https://github.com/NixOS/nixpkgs/assets/2313201/1730fc2b-16fc-4cb4-ad8c-58320df14b20)
That display named "Unknown-1" is not a real display, so I cannot see anything on it, and that was where all my application windows were hiding.  So Plasma 6.1 Wayland on Nvidia works, but there is a bug.
