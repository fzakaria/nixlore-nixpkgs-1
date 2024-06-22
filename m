From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixOS KDE plasma emojis missing in notifications
Date: Sat, 22 Jun 2024 20:57:27 +0000
Message-ID: <321826.c2184187928@nixpkgs.nixlore.dev>
In-Reply-To: <321826@nixpkgs.nixlore.dev>
References: <321826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321826#issuecomment-2184187928
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can you try display 👋 or 👋🏽?

It's also working.

![image](https://github.com/NixOS/nixpkgs/assets/14816024/5fb37ea1-17c0-47ec-abb4-e8425040defc)

> according to [here](https://superuser.com/a/1800211) its a [Qt bug](https://bugreports.qt.io/browse/QTBUG-80434)

That explains why it's monochrome instead of colorful ones. But it seems your issue is that they do not render at all, which seems to be a font selection issue.

Could you try also explicitly specifying a default emoji font by `fontconfig.defaultFonts.emoji = [ "Noto Color Emoji" ];` ?
