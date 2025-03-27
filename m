From: "izelnakri" <izelnakri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bitbox-bridge: init
Date: Thu, 27 Mar 2025 17:02:51 +0000
Message-ID: <392817.c2758796234@nixpkgs.nixlore.dev>
In-Reply-To: <392817@nixpkgs.nixlore.dev>
References: <392817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392817#issuecomment-2758796234
X-GitHub-Login: izelnakri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@HeitorAugustoLN @JohnRTitor requested changes are done.

> This isn't really needed, AFAIK services.udev.package will still pickup the rules from lib fine. But don't just take my word for it, you can verify the path yourself.

@JohnRTitor  I've specifically made this change after testing it on my NixOS machine and another archlinux machine that runs with nix. The other way created some issues as far as I remember. Please let me know below any other changes needed. Thanks! ;)
