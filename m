From: "mlaga97" <mlaga97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yubikey-manager: missing udev rules
Date: Sat, 12 Jul 2025 03:40:21 +0000
Message-ID: <424484.c3064612290@nixpkgs.nixlore.dev>
In-Reply-To: <424484@nixpkgs.nixlore.dev>
References: <424484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424484#issuecomment-3064612290
X-GitHub-Login: mlaga97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does adding `services.udev.packages = [ pkgs.yubikey-personalization ]` to your system configuration work as a workaround?
