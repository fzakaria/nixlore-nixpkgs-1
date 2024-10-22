From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox wrapper: ability to customise autoconfig.js
Date: Tue, 22 Oct 2024 12:14:14 +0000
Message-ID: <299595.c2429118009@nixpkgs.nixlore.dev>
In-Reply-To: <299595@nixpkgs.nixlore.dev>
References: <299595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299595#issuecomment-2429118009
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adminy Since the Firefox module uses policies to implement `programs.firefox.preferences`:

https://github.com/NixOS/nixpkgs/blob/8344fc9c5b25f982f9ac5f20e6bd5486098a4bba/nixos/modules/programs/firefox.nix#L329-L337

I don't think using policies explicitly will have any different effect. See about:policies#errors – there are a wide variety of prefs that cannot be set via policy for one reason or another.

Please let me know if I'm mistaken about this.
