From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: add "nvidia" to services.xserver.videoDrivers
Date: Mon, 21 Oct 2024 20:36:58 +0000
Message-ID: <344174.c2427670537@nixpkgs.nixlore.dev>
In-Reply-To: <344174@nixpkgs.nixlore.dev>
References: <344174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344174#issuecomment-2427670537
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@phanirithvij @SomeoneSerge as far as I understand, this assertion should be enough: https://github.com/NixOS/nixpkgs/pull/350339.

@phanirithvij can you confirm that you tried to `hardware.nvidia-toolkit-enable.enable = true;` and `hardware.nvidia.open = true;` as well? Just in case I misunderstood.
