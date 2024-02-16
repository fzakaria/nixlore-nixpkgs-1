From: "Ligthiago" <Ligthiago@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: aylurs-gtk-shell
Date: Fri, 16 Feb 2024 13:04:41 +0000
Message-ID: <289099.c1948353916@nixpkgs.nixlore.dev>
In-Reply-To: <289099@nixpkgs.nixlore.dev>
References: <289099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289099#issuecomment-1948353916
X-GitHub-Login: Ligthiago
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> not planned

The AGS developer is fine with adding the package to nixpkgs and even said it would be cool, as you can see here:
https://github.com/Aylur/ags/issues/251

I'm not sure it's really "not planned".


> Home manager offers more customizability than nixpkgs would offer, after all

You can simply upsteam the package to nixpkgs and the home-manager module to home-manager. Like Eww for example. Also it can work fine without HM module, it just fancy way to add package and symlink some dir with ags config to `.config/ags`.

Also package already written by dev, so just copy and paste with minor changes, like using fixed version, should be easy if someone wants to do this.
