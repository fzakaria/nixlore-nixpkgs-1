From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/emacs: add alternateEditor option
Date: Sat, 01 Jun 2024 06:44:20 +0000
Message-ID: <316230.c2143327354@nixpkgs.nixlore.dev>
In-Reply-To: <316230@nixpkgs.nixlore.dev>
References: <316230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316230#issuecomment-2143327354
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> one workaround for you is to keep at least one GUI frame always open.

Weird workaround imho. I don't want Emacs to be TUI, otherwise i'd choose emacs-nox as `emacs.package`.

Forgot to clarify, another reason why I wanna remove that script is to change the logic behind the package behaviour: 
- the behaviour will be consistent: if `emacs.package` a GUI edition (and it is one by default), a graphical window will always appear
- if a user desires to use emacs strictly in the terminal, they better set `emacs.package = pkgs.emacs-nox`
- otherwise they can always set EDITOR and VISUAL to the desired values explicitly
