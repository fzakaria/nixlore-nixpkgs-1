From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lutris: mouse capture issue in World of Warcraft
Date: Mon, 23 Sep 2024 20:25:42 +0000
Message-ID: <333806.c2369308514@nixpkgs.nixlore.dev>
In-Reply-To: <333806@nixpkgs.nixlore.dev>
References: <333806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333806#issuecomment-2369308514
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `lutris` or `lutris-unwrapped`?

The former.

> `with pkgs`or `programs.enable`?

There is no `programs.enable` option for lutris in NixOS, you simply put `pkgs.lutris` into `environment.systemPackages`.

(FYI: `with pkgs;` is just syntax sugar. I'd invite you to research how it works to avoid future confusion.) 

> Mine wine installation was simply `wine`. Should i have used `wineWowPackages.stable`?

Lutris comes with one of our WINE packages and also manages its own WINE packages.

> If you wish to inspect, i can send my nix configuration

That's always advisable. I doubt your issue has anything to do with NixOS though. I'd seek generic help with lutris/WINE in the appropriate forums first.  
If you figure out that this is indeed a NixOS issue in the process, you can of course come back with more details and we can re-open this.
