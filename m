From: "Alper-Celik" <Alper-Celik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `sudo systemctl soft-reboot` doesnt work
Date: Sun, 16 Aug 2026 12:01:36 +0000
Message-ID: <341564.c5307328467@nixpkgs.nixlore.dev>
In-Reply-To: <341564@nixpkgs.nixlore.dev>
References: <341564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341564#issuecomment-5307328467
X-GitHub-Login: Alper-Celik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as i understnd currently only nixos-rebuild switch changes the soft-reboot s target generation https://github.com/NixOS/nixpkgs/pull/514100#issuecomment-4446497537 , so we need nixos-rebuild boot to change the target genaration of the soft-reboot make it work as expected. 

tho it is still better than not having it, switch might not be able to upgrade everything like the dbus-broker switch and doing switch + soft-reboot can be used to upgrade user space fully
