From: "30350n" <30350n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM does not inherit XKB layout
Date: Mon, 06 May 2024 13:11:43 +0000
Message-ID: <307882.c2095988147@nixpkgs.nixlore.dev>
In-Reply-To: <307882@nixpkgs.nixlore.dev>
References: <307882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307882#issuecomment-2095988147
X-GitHub-Login: 30350n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also having this issue and for me atleast everything seems to be set correctly in `/etc/X11/xorg.conf.d/00-keyboard.conf`:

```
Section "InputClass" 
  Identifier "Keyboard catchall" 
  MatchIsKeyboard "on" 
  Option "XkbModel" "pc104" 
  Option "XkbLayout" "de" 
  Option "XkbOptions" "" 
  Option "XkbVariant" "" 
EndSection 
```
