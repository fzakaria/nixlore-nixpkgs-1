From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.lexilang: init at 1.0.1, python311Packages.libretranslate: 1.5.2 -> 1.5.5
Date: Wed, 21 Feb 2024 00:23:32 +0000
Message-ID: <282824.c1955492428@nixpkgs.nixlore.dev>
In-Reply-To: <282824@nixpkgs.nixlore.dev>
References: <282824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282824#issuecomment-1955492428
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Translation works, but language detection is broken, logs:

Seems to work for me. But no expert on `libretranslate` here.

```bash
$ ./result/bin/libretranslate --host 0.0.0.0
Updating language models
Found 86 models
Downloading Albanian → English (1.9) ...
Downloading Arabic → English (1.0) ...
[....]
```
