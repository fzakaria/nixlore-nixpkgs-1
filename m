From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GnuCash reports viewer broken with nvidia on Xorg (workaround available)
Date: Sun, 18 Feb 2024 23:56:47 +0000
Message-ID: <288641.c1951490160@nixpkgs.nixlore.dev>
In-Reply-To: <288641@nixpkgs.nixlore.dev>
References: <288641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288641#issuecomment-1951490160
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the detailed report! I tried testing it on my NVIDIA RTX 3060 (relevant config [here](https://github.com/nevivurn/nixos-config/blob/1df9b80e49c35582e03ab0d98a174f9259ca813c/systems/nvidia-vm/default.nix#L116-L123), gnome Wayland), but was still unable to reproduce your issue. Unfortunately, I'm not too familiar with either the graphics stuff or webkit to investigate this issue much further, sorry.

I agree that this likely caused by an issue outside of GnuCash packaging, but we can leave this issue open as it is a real problem experienced by some GnuCash users.
