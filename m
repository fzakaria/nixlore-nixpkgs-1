From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.py3status: Fix typelib
Date: Wed, 27 Nov 2024 19:20:36 +0000
Message-ID: <359630.c2504627775@nixpkgs.nixlore.dev>
In-Reply-To: <359630@nixpkgs.nixlore.dev>
References: <359630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359630#issuecomment-2504627775
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just out of curiosity looked whole list of depenencies and found out that pydbus can be removed from list, because at py3status 3.60 we stopped using pydbus. Found it in two lists:
> 
> https://github.com/NixOS/nixpkgs/blob/47e0d37b8ad949319ff261d750baed7d4b500971/pkgs/development/python-modules/py3status/default.nix#L16
> 
> and
> 
> https://github.com/NixOS/nixpkgs/blob/47e0d37b8ad949319ff261d750baed7d4b500971/pkgs/development/python-modules/py3status/default.nix#L43

The package was still at 3.59, updated it and removed the dep
