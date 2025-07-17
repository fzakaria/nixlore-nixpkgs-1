From: "denisfalqueto" <denisfalqueto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: axel
Date: Thu, 17 Jul 2025 00:28:33 +0000
Message-ID: <425275.c3081938150@nixpkgs.nixlore.dev>
In-Reply-To: <425275@nixpkgs.nixlore.dev>
References: <425275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425275#issuecomment-3081938150
X-GitHub-Login: denisfalqueto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makefile.am must be patched also, to substitute

```
SUBDIRS = po
```

to 

```
SUBDIRS =
```

This fixes the second error that I've got.
