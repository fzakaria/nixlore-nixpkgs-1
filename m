From: "bratfizyk" <bratfizyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error while creating a DigitalOcean image file
Date: Tue, 02 Jul 2024 21:41:18 +0000
Message-ID: <322588.c2204502047@nixpkgs.nixlore.dev>
In-Reply-To: <322588@nixpkgs.nixlore.dev>
References: <322588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322588#issuecomment-2204502047
X-GitHub-Login: bratfizyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @aanderse, thanks for replying to this.
I've updated my system flake and I confirm I can now successfully execute `nix-build ./image.nix`.
Regarding specific commit - I think this is the line we're searching for, right?

![image](https://github.com/NixOS/nixpkgs/assets/10075099/a8479480-b514-47b3-94ee-dad2e3033481)

So assuming I read this correctly, now I'm on `2741b4b489b55df32afac57bc4bfd220e8bf617e`, while previously I was on `a71e967ef3694799d0c418c98332f7ff4cc5f6af`.
