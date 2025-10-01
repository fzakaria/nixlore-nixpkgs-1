From: "sithlord48" <sithlord48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/services/deskflow
Date: Wed, 01 Oct 2025 11:33:26 +0000
Message-ID: <413345.c3355902768@nixpkgs.nixlore.dev>
In-Reply-To: <413345@nixpkgs.nixlore.dev>
References: <413345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413345#issuecomment-3355902768
X-GitHub-Login: sithlord48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree there is some value in having both `input-leap` and `deskflow`  as options. They are network compatible so you can mix and match them on the network. The code has changed alot and one could have a bug the other does not.

You may want to consider them to be conflicting packages. They use the same port for the server. And you can't run them both at the same time for that reason (unless you change the port one uses).

Edit: 
My order of use is deskflow > input-leap depending on what package i can get for the distro. Unless my client is using a wayland compositor (or a flatpak)  then i would prefer deskflow since it can restore the remote desktop token so you do not need to be prompted to allow remote input on start up of the client.
