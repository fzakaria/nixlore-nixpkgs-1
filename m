From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia-container-toolkit: add option for driver path
Date: Mon, 20 May 2024 15:35:39 +0000
Message-ID: <312253.c2120703362@nixpkgs.nixlore.dev>
In-Reply-To: <312253@nixpkgs.nixlore.dev>
References: <312253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312253#issuecomment-2120703362
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it would be reasonable since, as far as I know, the easiest way to make it work is to implement something similar to what this option does.

Thank you, I have created https://github.com/nix-community/NixOS-WSL/pull/478. Let me know if that looks fine or if you think it can be improved somehow.

> Additionally, I think it is worth noting that since WSL aims to simplify the interaction between Linux and the Windows host as much as possible, we should avoid duplicates and rely solely on the native drivers.

I might be missing here a bit, sorry. With this comment you mean that you encourage to use the `useWindowsDriver=true` option? This is what you mean with the native drivers, right? Or am I misunderstanding?
