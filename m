From: "max06" <max06@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting `networking.hostName` requires reboot
Date: Wed, 25 Dec 2024 19:52:13 +0000
Message-ID: <363368.c2561987019@nixpkgs.nixlore.dev>
In-Reply-To: <363368@nixpkgs.nixlore.dev>
References: <363368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363368#issuecomment-2561987019
X-GitHub-Login: max06
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least my nixos here doesn't have that systemd service.

Wait! Need to correct myself. The service is called `systemd-hostnamed.service` and it exists in nixos.
