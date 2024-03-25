From: "lk108" <lk108@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deltatouch: init at 1.4.0
Date: Mon, 25 Mar 2024 18:22:11 +0000
Message-ID: <289642.c2018634370@nixpkgs.nixlore.dev>
In-Reply-To: <289642@nixpkgs.nixlore.dev>
References: <289642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289642#issuecomment-2018634370
X-GitHub-Login: lk108
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do I add a new account?

You don't see the necessary icons, quote from link2xt above:
$ nix profile install nixpkgs#qt5ct nixpkgs#lomiri.suru-icon-theme
$ export QT_QPA_PLATFORMTHEME=qt5ct
$ qt5ct # select Suru icon theme
