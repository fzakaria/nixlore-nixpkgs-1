From: "hxtmdev" <hxtmdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma6 plasmashell: task manager icons break with nixos rebuild
Date: Fri, 08 Nov 2024 16:23:12 +0000
Message-ID: <322023.c2465204587@nixpkgs.nixlore.dev>
In-Reply-To: <322023@nixpkgs.nixlore.dev>
References: <322023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322023#issuecomment-2465204587
X-GitHub-Login: hxtmdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `applications:steam.desktop`

Nice!

A crude one-liner to rewrite the line
```
sed '/^launchers=/s/file:\/\/[^,]*\/\([^,/]*\)/applications:\1/g' -i ~/.config/plasma-org.kde.plasma.desktop-appletsrc
```
