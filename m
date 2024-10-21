From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: add "nvidia" to services.xserver.videoDrivers
Date: Mon, 21 Oct 2024 18:30:54 +0000
Message-ID: <344174.c2427433757@nixpkgs.nixlore.dev>
In-Reply-To: <344174@nixpkgs.nixlore.dev>
References: <344174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344174#issuecomment-2427433757
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @phanirithvij and sorry for the breakage!

I am opening a PR to fix this issue. No need to add that as part of breaking changes as I understand because it’s a bug. The “nvidia” string should not be appended to videoDrivers if hardware.nvidia.open is true.
