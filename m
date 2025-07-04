From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c99sh: init at 1.1.1
Date: Fri, 04 Jul 2025 14:33:06 +0000
Message-ID: <422311.c3036520687@nixpkgs.nixlore.dev>
In-Reply-To: <422311@nixpkgs.nixlore.dev>
References: <422311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422311#issuecomment-3036520687
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I just use `stdenv` instead?

Nope, I literally said: patch or wrap the script. Otherwise you get this:
```console
$ /tmp/someshit.c
/home/acid/src/nixpkgs/result/bin/c99sh: line 203: cc: command not found
```
