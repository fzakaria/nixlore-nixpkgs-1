From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia-container-toolkit: add option for driver path
Date: Mon, 20 May 2024 06:57:30 +0000
Message-ID: <312253.c2119797317@nixpkgs.nixlore.dev>
In-Reply-To: <312253@nixpkgs.nixlore.dev>
References: <312253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312253#issuecomment-2119797317
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for pointing out https://github.com/nix-community/NixOS-WSL/issues/433. I wasn't aware that NixOS WSL had this wsl.useWindowsDriver which solves the issue.

I cannot help but think that there must be something we can do (at the NixOS-WSL level) to improve this user experience. If:

- `config.wsl.enable` is true, and
- `config.hardware.nvidia-container-toolkit.enable` is true,

Then, we can set `wsl.useWindowsDriver = true`, would that be reasonable from the NixOS-WSL standpoint?

> For reference, I couldn't make it work (without the above mentioned option) using the --driver-root and --library-search-path flags from nvidia-ctk cdi generate:

Thanks for the input.
