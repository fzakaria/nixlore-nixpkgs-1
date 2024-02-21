From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.lexilang: init at 1.0.1, python311Packages.libretranslate: 1.5.2 -> 1.5.5
Date: Wed, 21 Feb 2024 09:16:06 +0000
Message-ID: <282824.c1956206611@nixpkgs.nixlore.dev>
In-Reply-To: <282824@nixpkgs.nixlore.dev>
References: <282824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282824#issuecomment-1956206611
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems to work for me. But no expert on `libretranslate` here.

Request:
```
% curl 'http://0.0.0.0:5000/detect' \
  -H 'accept: application/json' \
  -H 'Content-Type: application/x-www-form-urlencoded' \
  -d 'q=guten%20morgen'

[{"confidence":0.0,"language":"en"}]
```

Logs:
```
Running on http://0.0.0.0:5000
Compiling database...
[Errno 2] No such file or directory: '/nix/store/r1k8wqws2bcdw5s8bkh46b6f6x3fyamq-python3.11-lexilang-1.0.1/lib/python3.11/site-packages/dictionaries/afrikaans.txt'
```
