From: "sigonze" <sigonze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: hid-fanatecff
Date: Tue, 16 Jul 2024 05:08:32 +0000
Message-ID: <271117.c2230035971@nixpkgs.nixlore.dev>
In-Reply-To: <271117@nixpkgs.nixlore.dev>
References: <271117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271117#issuecomment-2230035971
X-GitHub-Login: sigonze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally I was able to make it work with xanmod. The solution is to replace `${kernel.version}` by `${kernel.modDirVersion}`.
https://github.com/sigonze/nixos-config/blob/main/hid-fanatecff/default.nix
For udev rules, `games` group has to be created and `linuxConsoleTools` has to be installed.
