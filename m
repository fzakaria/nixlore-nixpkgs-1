From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice-qt doesn't start
Date: Mon, 26 Feb 2024 13:57:12 +0000
Message-ID: <291571.c1964208429@nixpkgs.nixlore.dev>
In-Reply-To: <291571@nixpkgs.nixlore.dev>
References: <291571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291571#issuecomment-1964208429
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty sure that by the time `rr` comes into play something bad has already happened. It's a debugger, not something needed in normal operation.

What `readlink -f $(type -P libreoffice)` tells you? `/nix/store/3a5nz3xb5vcixlflcl92c75xii6q1amn-libreoffice-7.6.4.1-wrapped/bin/libreoffice`?

Creating a fresh user account and running LibreOffice from `libreoffice-qt` from there (to my main Xorg session, which has no DE though) works fine for me.
