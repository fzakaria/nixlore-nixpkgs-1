From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issues with libinput/dconf/sddm
Date: Mon, 04 Mar 2024 15:23:34 +0000
Message-ID: <293278.c1976833631@nixpkgs.nixlore.dev>
In-Reply-To: <293278@nixpkgs.nixlore.dev>
References: <293278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293278#issuecomment-1976833631
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh really, weird that I see changes depending on whether I enable it or not… I just run it from Konsole like:
```
$ setxkbmap fr bepo
$ setxkbmap -option ctrl:swapcaps
```
See also the bug I filled in SDDM https://github.com/sddm/sddm/issues/1880
