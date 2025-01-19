From: "patata3000" <patata3000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kanata: filtering device doesn't work
Date: Sun, 19 Jan 2025 21:54:56 +0000
Message-ID: <375065.c2601036062@nixpkgs.nixlore.dev>
In-Reply-To: <375065@nixpkgs.nixlore.dev>
References: <375065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375065#issuecomment-2601036062
X-GitHub-Login: patata3000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so I added this line in `kanata.kbd` and it's working. I close the issue.

```lisp
(defcfg
  ;; ...
  linux-dev /dev/input/event0 ;; This one
)
```
