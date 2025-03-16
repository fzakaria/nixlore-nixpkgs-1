From: "Tenshou170" <Tenshou170@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: protonvpn-gui: timeout
Date: Sun, 16 Mar 2025 16:49:25 +0000
Message-ID: <307462.c2727538574@nixpkgs.nixlore.dev>
In-Reply-To: <307462@nixpkgs.nixlore.dev>
References: <307462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307462#issuecomment-2727538574
X-GitHub-Login: Tenshou170
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi. Do you have any update for this? Also, is someone else still seeing connection issues with the latest package?

Yep, on nixos-unstable (25.05), using GNOME + COSMIC.

Both protocols OpenVPN works with my current config, just Wireguard isn't.

I mainly need Wireguard to work since I'm intending to daily drive COSMIC as it doesn't work with OpenVPN for some reason, probably it doesn't have OpenVPN implementation with it's networking module or something.

Here are [my configs](https://mega.nz/folder/LKIFmCBC#QHISZx-3AUL2A-25GxTsfA), with configuration, flake.nix|flake.lock, hardware-configuration just in case.

I will appreciate any feedback or suggestion to mess up with my already messy config to get things working. I have been using NixOS for 3 months now and still have troubles to make some thing work for my daily driving.
