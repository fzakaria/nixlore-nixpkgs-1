From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _86Box-with-roms: 4.2 -> 4.2.1
Date: Tue, 03 Sep 2024 21:33:16 +0000
Message-ID: <339222.c2327478070@nixpkgs.nixlore.dev>
In-Reply-To: <339222@nixpkgs.nixlore.dev>
References: <339222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339222#issuecomment-2327478070
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jchv Found this, I wonder if that is still the case:

https://discourse.nixos.org/t/how-to-deal-with-two-versions-of-a-package-in-by-name/40841/4

On my end, I would not mind using...

```nix
(_86Box.override {
    unfreeEnableRoms = true;
    unfreeEnableDiscord = true;
 })
 ```
 
 ...directly, if we cannot have aliases.
