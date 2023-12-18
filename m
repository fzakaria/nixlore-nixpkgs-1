From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unityhub, Attempt to free invalid pointer
Date: Mon, 18 Dec 2023 15:30:33 +0000
Message-ID: <275213.c1860820339@nixpkgs.nixlore.dev>
In-Reply-To: <275213@nixpkgs.nixlore.dev>
References: <275213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275213#issuecomment-1860820339
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another bug, might be the actual issue.

```
(Unity:11807): Gtk-CRITICAL **: 16:29:53.599: gtk_container_foreach: assertion 'GTK_IS_CONTAINER (container)' failed
```
```
Unable to load player prefs
```
```
../../third_party/tcmalloc/chromium/src/tcmalloc.cc:289] Attempt to free invalid pointer 0x564dc9d7c5a0 
```

May be related from my radeon card?
