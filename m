From: "Andreas02-dev" <Andreas02-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] protonvpn-gui: 4.1.10 -> 4.3.0
Date: Fri, 19 Apr 2024 15:24:57 +0000
Message-ID: <302011.c2066805627@nixpkgs.nixlore.dev>
In-Reply-To: <302011@nixpkgs.nixlore.dev>
References: <302011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302011#issuecomment-2066805627
X-GitHub-Login: Andreas02-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @WolfangAukang ,

Unfortunately I am currently unable to fully test as I am running 23.11 Tapir which doesn't seem to have the required NM version for the latest ProtonVPN versions:

`gi.repository.GLib.GError: nm-connection-error-quark: connection.autoconnect-ports: unknown property (7)`

[1.44.4 - The current version in 23.11 Tapir](https://networkmanager.dev/docs/api/1.44.4/settings-connection.html)
[1.46.0 - The latest stable version, can be found in NixOS Unstable](https://networkmanager.dev/docs/api/1.46/settings-connection.html)

I have taken a stab at upgrading to the newest 4.3.0 version by incorporating your changes and looking at the unofficial Flatpak build for ProtonVPN.

My branch with the 4.3.0 version can be found here: https://github.com/Andreas02-dev/nixpkgs/tree/upgrade/protonvpn-gui_to_4-3-0

If you are able to run the 1.46.0 NetworkManager, could you maybe test if the 4.3.0 version works for you?
