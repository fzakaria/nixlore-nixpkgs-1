From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrdp: 0.10.1 -> 0.10.3, xorgxrdp: 0.10.2 -> 0.10.4
Date: Thu, 29 May 2025 00:31:48 +0000
Message-ID: <409534.c2917909543@nixpkgs.nixlore.dev>
In-Reply-To: <409534@nixpkgs.nixlore.dev>
References: <409534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409534#issuecomment-2917909543
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Probably Xorg wants to add every gpu. This is not possible in a headless session. Also xorgxrdp and xrdp must match
> 
> if not done already also compile xorgxrdp (https://github.com/neutrinolabs/xorgxrdp)
> replace /etc/X11/xrdp/xorg.conf with https://github.com/neutrinolabs/xorgxrdp/blob/devel/xrdpdev/xorg.conf (make a backup if you made some changes to that file)
> Since you are on debian: check if param=/usr/lib/xorg/Xorg is the path you are using under the [Xorg] section in /etc/xrdp/sesman.ini
