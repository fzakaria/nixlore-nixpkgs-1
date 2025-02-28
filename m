From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moondeck-buddy: init at 1.6.3
Date: Fri, 28 Feb 2025 12:53:30 +0000
Message-ID: <375287.c2690578486@nixpkgs.nixlore.dev>
In-Reply-To: <375287@nixpkgs.nixlore.dev>
References: <375287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375287#issuecomment-2690578486
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package was updated upstream with the same version, so it needs to be updated to `sha256-OMgcxRpXhZNfvixq4PTeKfddCTzaqMGaaxaNFOWEnTw=`

This is how I have this all working in my setup.
- [Sunshine setup](https://github.com/keenanweaver/nix-config/blob/f5909a4f4c92e4f56601609cee7e9f986e40d267/modules/apps/sunshine/default.nix#L30)
- [Firewall](https://github.com/keenanweaver/nix-config/blob/f5909a4f4c92e4f56601609cee7e9f986e40d267/modules/profiles/gaming/gaming.nix#L266)
- [Overlay](https://github.com/keenanweaver/nix-config/blob/f5909a4f4c92e4f56601609cee7e9f986e40d267/packages/overlay.nix#L9)
- [Autostart so I don't have to think about.](https://github.com/keenanweaver/nix-config/blob/f5909a4f4c92e4f56601609cee7e9f986e40d267/modules/profiles/gaming/gaming.nix#L815)

I do have to remove the pairing and readd it to Moonlight every so often, but otherwise seems to work normally.
