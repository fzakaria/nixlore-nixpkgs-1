From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent changes break emacs-macport build
Date: Thu, 05 Sep 2024 04:34:48 +0000
Message-ID: <331583.c2330577763@nixpkgs.nixlore.dev>
In-Reply-To: <331583@nixpkgs.nixlore.dev>
References: <331583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331583#issuecomment-2330577763
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case anyone else is trying to build Emacs macport for macOS, this gets it building again:
```
configureFlags = [ "CFLAGS=-DMAC_OS_X_VERSION_MAX_ALLOWED=101201" ];
```
