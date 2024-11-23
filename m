From: "acmelabrat" <acmelabrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix UI language selection in virtualbox
Date: Sat, 23 Nov 2024 11:40:03 +0000
Message-ID: <358400.c2495450331@nixpkgs.nixlore.dev>
In-Reply-To: <358400@nixpkgs.nixlore.dev>
References: <358400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358400#issuecomment-2495450331
X-GitHub-Login: acmelabrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix is mimicked from Debian install of VirtualBox.

Tested this on NixOS by using `nixos-rebuild -I nixpkgs=<path_to_local_repo> switch`.

One peculiarity is that virtualbox installed under `environment.systemPackages` shows the language selection correctly (more than built-in/English) without this patch. Mind you, VirtualBox of course can't start any VMs if it is installed this way.
