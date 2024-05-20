From: "loicreynier" <loicreynier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia-container-toolkit: add option for driver path
Date: Mon, 20 May 2024 10:44:33 +0000
Message-ID: <312253.c2120184585@nixpkgs.nixlore.dev>
In-Reply-To: <312253@nixpkgs.nixlore.dev>
References: <312253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312253#issuecomment-2120184585
X-GitHub-Login: loicreynier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Then, we can set `wsl.useWindowsDriver = true`, would that be reasonable from the NixOS-WSL standpoint?

I think it would be reasonable since, as far as I know, the easiest way to make it work is to implement something similar to what this option does.

Additionally, I think it is worth noting that since WSL aims to simplify the interaction between Linux and the Windows host as much as possible, we should avoid duplicates and rely solely on the native drivers.
