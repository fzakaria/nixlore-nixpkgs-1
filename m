From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbeaver-bin fails to start in master branch
Date: Tue, 30 Jul 2024 14:44:12 +0000
Message-ID: <330889.c2258531338@nixpkgs.nixlore.dev>
In-Reply-To: <330889@nixpkgs.nixlore.dev>
References: <330889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330889#issuecomment-2258531338
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there was some changes in openjdk17, like this:
```
- , enableGnome2 ? true, gtk3, gnome_vfs, glib, GConf
+ , enableGtk ? true, gtk3, glib
```
but I can't find anything about SWT
