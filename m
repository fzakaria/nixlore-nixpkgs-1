From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-graphs: init at 1.7.2
Date: Tue, 12 Mar 2024 10:14:48 +0000
Message-ID: <295021.c1991265957@nixpkgs.nixlore.dev>
In-Reply-To: <295021@nixpkgs.nixlore.dev>
References: <295021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295021#issuecomment-1991265957
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ result/bin/graphs
Traceback (most recent call last):
  File "/nix/store/5c3kjz0qr2wnw1zkzg7fx18v6winpya8-gnome-graphs-1.7.2/bin/.graphs-wrapped", line 45, in <module>
    locale.bindtextdomain("graphs", "/nix/store/5c3kjz0qr2wnw1zkzg7fx18v6winpya8-gnome-graphs-1.7.2/share/locale")
    ^^^^^^^^^^^^^^^^^^^^^
AttributeError: module 'locale' has no attribute 'bindtextdomain'
```
So no support for platforms other than Linux: https://www.gnu.org/software/gnulib/manual/html_node/bindtextdomain.html
