From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbeaver-bin fails to start in master branch
Date: Wed, 31 Jul 2024 11:34:49 +0000
Message-ID: <330889.c2260310309@nixpkgs.nixlore.dev>
In-Reply-To: <330889@nixpkgs.nixlore.dev>
References: <330889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330889#issuecomment-2260310309
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've been hit by this today. I've noticed that dbeaver (or SWT underneath) says that it can't find swt-pi3 and it's trying to use swt-pi4 as fallback, but in my home dir there is this file:
> 
> ```shell
> $ ls ~/.swt/lib/linux/x86_64/
> libswt-pi3-gtk-4965r11.so
> ```
> 
> I've tried to remove `~/.swt` but it got recreated after running dbeaver again.
> 
> Maybe this can help find the problem...

Maybe that file is a product of the error, I don't have it:
```console
~/.swt ❯ command ls ~/.swt
trims.prefs
```
