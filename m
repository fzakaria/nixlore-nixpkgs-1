From: "GamerBene19" <GamerBene19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yubikey-manager: missing udev rules
Date: Sat, 12 Jul 2025 08:55:06 +0000
Message-ID: <424484.c3064960984@nixpkgs.nixlore.dev>
In-Reply-To: <424484@nixpkgs.nixlore.dev>
References: <424484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424484#issuecomment-3064960984
X-GitHub-Login: GamerBene19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does adding `services.udev.packages = [ pkgs.yubikey-personalization ]` to your system configuration work as a workaround?

It does, that is what I am already using at the moment.
Sorry, could have added that info
