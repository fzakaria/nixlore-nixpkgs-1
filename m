From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ubuntu-sans{,-mono}: rename from ubuntu_font_family, 0.83 -> 1.004
Date: Tue, 20 Feb 2024 15:34:49 +0000
Message-ID: <290014.c1954479149@nixpkgs.nixlore.dev>
In-Reply-To: <290014@nixpkgs.nixlore.dev>
References: <290014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290014#issuecomment-1954479149
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does affect the default fonts in Cinnamon module (as we uses Mint's defaults). Personally I would be interested in how Ubuntu is packaging this, if the package is simply updated there then I guess we will have to start looking into patching mint-artworks; if the old one is still kept then I guess I will prefer staying on the old one :thinking: 

![](https://github.com/NixOS/nixpkgs/assets/20080233/750306eb-337a-4224-9b6b-5fdb398c1c64)
