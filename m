From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcord: add libnotify; fix notifications
Date: Sun, 07 Jan 2024 09:22:52 +0000
Message-ID: <279306.c1880003098@nixpkgs.nixlore.dev>
In-Reply-To: <279306@nixpkgs.nixlore.dev>
References: <279306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279306#issuecomment-1880003098
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose you are referring to this check: https://github.com/electron/electron/blob/v28.0.0/shell/browser/notifications/linux/libnotify_notification.cc#L60

But even with wrapping this additional lib, and all permissions enabled in settings, I'm not able to get desktop notifications from webcord (while I do get them from other electron apps like signal).

fwiw, I also can't get notifs working on Arch with either of their AUR webcord packages, nor even the official appimage
