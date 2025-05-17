From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zathura: Doesn't open pdf files.
Date: Sat, 17 May 2025 06:34:12 +0000
Message-ID: <406988.c2888141066@nixpkgs.nixlore.dev>
In-Reply-To: <406988@nixpkgs.nixlore.dev>
References: <406988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406988#issuecomment-2888141066
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oddly enough, when I change my config to:
```
      # zathura
      (zathura.override {
        useMupdf = false;
      })
```
I still get the same zathura.
Also the same when I set ``useMupdf`` to true;.


When I run ``nix profile install nixpkgs#zathura``, I get a working zathura.

What else can I do to troubleshoot my broken system-zathura?
