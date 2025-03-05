From: "walseb" <walseb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: notmuch: version 0.38.3 fails to build
Date: Wed, 05 Mar 2025 20:46:42 +0000
Message-ID: <387345.c2702034139@nixpkgs.nixlore.dev>
In-Reply-To: <387345@nixpkgs.nixlore.dev>
References: <387345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387345#issuecomment-2702034139
X-GitHub-Login: walseb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@garry-cairns 
>EDIT_: Actually a whole pile of stuff in emacs seems goosed just now, might be an additional issue.

I'm getting this error for many packages:
```
emacs-aio> Error: error ("Can't read whole string")
emacs-aio>   error("Can't read whole string")
emacs-aio>   package-read-from-string("((emacs \"26.1\"))")
emacs-aio>   lm-package-requires()
```
Is that what you are seeing also?
