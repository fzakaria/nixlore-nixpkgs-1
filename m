From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ubuntu-sans{,-mono}: rename from ubuntu_font_family, 0.83 -> 1.004
Date: Wed, 21 Feb 2024 23:41:14 +0000
Message-ID: <290014.c1958360394@nixpkgs.nixlore.dev>
In-Reply-To: <290014@nixpkgs.nixlore.dev>
References: <290014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290014#issuecomment-1958360394
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like nixosTests.cinnamon does not build yet, it sounds like this is not how other fontconfig configurations are built. https://github.com/NixOS/nixpkgs/blob/46d3bc293531c209a771802770e7d066686d92c3/nixos/modules/config/fonts/fontconfig.nix#L176

(It looks like ubuntu did ship [both versions](https://packages.ubuntu.com/noble/fonts-ubuntu-classic), I am happy to be listed as maintainer of the old one...)
