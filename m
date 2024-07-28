From: "donottellmetonottellyou" <donottellmetonottellyou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KMail: missing dependencies
Date: Sun, 28 Jul 2024 17:48:39 +0000
Message-ID: <329423.c2254593434@nixpkgs.nixlore.dev>
In-Reply-To: <329423@nixpkgs.nixlore.dev>
References: <329423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329423#issuecomment-2254593434
X-GitHub-Login: donottellmetonottellyou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue has been resolved in the channel `nixos-24.05-small`.

For anyone wanting to install `kmail`, `kontact`, or `merkuro` in Plasma 6, the proper way (once it is released on `nixos-24.05`) is to add the following to your nix config:
```nix
  programs.kde-pim = {
    kmail = true;
    kontact = true;
    merkuro = true;
  };
```
`kde-pim` is enabled by default with `services.desktopManager.plasma6.enable`
