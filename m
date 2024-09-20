From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] steam: decimate
Date: Fri, 20 Sep 2024 04:30:39 +0000
Message-ID: <341219.c2362789713@nixpkgs.nixlore.dev>
In-Reply-To: <341219@nixpkgs.nixlore.dev>
References: <341219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341219#issuecomment-2362789713
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was set but unsetting didn't help

```
> echo $GDK_PIXBUF_MODULE_FILE
/nix/store/7d77h6hhjpf5rxirxk7kqckq11wkn75z-gdk-pixbuf-loaders.cache
> set -e GDK_PIXBUF_MODULE_FILE
> echo $GDK_PIXBUF_MODULE_FILE
[empty]
```
