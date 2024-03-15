From: "tschai-yim" <tschai-yim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt6 syncthingtray on GNOME is broken
Date: Fri, 15 Mar 2024 07:30:58 +0000
Message-ID: <295345.c1999085060@nixpkgs.nixlore.dev>
In-Reply-To: <295345@nixpkgs.nixlore.dev>
References: <295345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295345#issuecomment-1999085060
X-GitHub-Login: tschai-yim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was about to write that I got it reproduced on a default GNOME installation, but I noticed I forgot to install the [appindicator extension](https://search.nixos.org/packages?channel=unstable&show=gnomeExtensions.appindicator) which fixed the issue in the VM. So it's probably something with my config, not with the package itself.
