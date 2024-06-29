From: "erykwieliczko" <erykwieliczko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.systemd.enable breaks the boot.initrd.network.ssh.authorizedKeys
Date: Sat, 29 Jun 2024 17:33:55 +0000
Message-ID: <294032.c2198270946@nixpkgs.nixlore.dev>
In-Reply-To: <294032@nixpkgs.nixlore.dev>
References: <294032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294032#issuecomment-2198270946
X-GitHub-Login: erykwieliczko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@garret I just ssh to shell and execute `/bin/cryptsetup-askpass` manually. No need to spend more time than required on a temporary solution.
