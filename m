From: "virtualfuzz" <virtualfuzz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-mime can't set default because qtpaths is not found
Date: Sat, 31 Aug 2024 14:08:33 +0000
Message-ID: <338263.c2322907851@nixpkgs.nixlore.dev>
In-Reply-To: <338263@nixpkgs.nixlore.dev>
References: <338263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338263#issuecomment-2322907851
X-GitHub-Login: virtualfuzz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
~ $ realpath $(which xdg-mime) 
/nix/store/i1gp2kxzmpc5pl66023gmn0nax9b5jby-xdg-utils-1.2.1/bin/xdg-mime
```
