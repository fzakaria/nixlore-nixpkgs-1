From: "ReLoneR1" <ReLoneR1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lutris: mouse capture issue in World of Warcraft
Date: Mon, 23 Sep 2024 15:53:12 +0000
Message-ID: <333806.c2368707025@nixpkgs.nixlore.dev>
In-Reply-To: <333806@nixpkgs.nixlore.dev>
References: <333806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333806#issuecomment-2368707025
X-GitHub-Login: ReLoneR1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu 
> Until you have found a concrete error that is likely to be caused by nixpkgs, I'm going to close this.

What is the correct way of installing lutris? 
1) `lutris` or `lutris-unwrapped`?
2) `with pkgs`or `programs.enable`?

Mine installation is `lutris`, `with pkgs`. Is there a possibility that it caused the issue?

Mine wine installation was simply `wine`. Should i have used `wineWowPackages.stable`?

If you wish to inspect, i can send my nix configuration
