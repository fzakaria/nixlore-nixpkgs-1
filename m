From: "YievCkim" <YievCkim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Euro symbol not displayed on console (consider adding console.keyMapToggle)
Date: Tue, 23 Apr 2024 05:13:49 +0000
Message-ID: <301419.c2071422858@nixpkgs.nixlore.dev>
In-Reply-To: <301419@nixpkgs.nixlore.dev>
References: <301419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301419#issuecomment-2071422858
X-GitHub-Login: YievCkim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is exactly what I need to do on arch linux, you will see I need 2 different options to set the keyboard layout in console KEYMAP **and** KEYMAP_TOGGLE:

```
KEYMAP=fr-latin9
FONT=eurlatgr
XKBLAYOUT=fr
KEYMAP_TOGGLE=euro2
XKBMODEL=pc105
XKBVARIANT=latin9
XKBOPTIONS=terminate:ctrl_alt_bksp
```
