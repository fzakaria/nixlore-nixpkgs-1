From: "LDprg" <LDprg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus-broker fails to start
Date: Wed, 10 Apr 2024 12:01:35 +0000
Message-ID: <302771.c2047362866@nixpkgs.nixlore.dev>
In-Reply-To: <302771@nixpkgs.nixlore.dev>
References: <302771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302771#issuecomment-2047362866
X-GitHub-Login: LDprg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SFrijters For dbus in stage 1 there is an option 'boot.initrd.systemd.dbus.enable'.
