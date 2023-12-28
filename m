From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Remove GTK2 from a typical plasma installation
Date: Thu, 28 Dec 2023 13:15:50 +0000
Message-ID: <270266.c1871168496@nixpkgs.nixlore.dev>
In-Reply-To: <270266@nixpkgs.nixlore.dev>
References: <270266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270266#issuecomment-1871168496
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not happy about this, the gtk2 pinentry flavor was the only one that handled both tty and graphical prompts correctly and this message for people using it is also rather unfortunate:

```
A definition for option `programs.gnupg.agent.pinentryFlavor' is not of type `null or one of "curses", "tty", "emacs", "gnome3", "qt"'.  Definition values:
       - In `/nix/store/m2kzbqxvqgqv53hhxbn8lxxc187kwxjh-source/modules/default.nix': "gtk2"
```
Especially because that is not the file, where I defined my pinentry flavor. @SuperSandro2000
