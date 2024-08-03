From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tor browser crashes when using bridges
Date: Sat, 03 Aug 2024 22:13:31 +0000
Message-ID: <331851.c2267174263@nixpkgs.nixlore.dev>
In-Reply-To: <331851@nixpkgs.nixlore.dev>
References: <331851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331851#issuecomment-2267174263
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kernel reports segfault:
```
[25487.804539] lyrebird[36436]: segfault at 4002e0 ip 00007fd05b15f8e8 sp 00007ffc977d2090 error 7 in ld-linux-x86-64.so.2[7fd05b141000+28000] likely on CPU 7 (core 3, socket 0)
[25487.804548] Code: ff 00 00 00 00 0f 85 48 07 00 00 e8 72 26 ff ff 48 89 85 60 fd ff ff 48 8b 85 98 fd ff ff 48 8b 80 e8 00 00 00 48 85 c0 74 04 <4c> 89 70 08 41 c7 46 18 01 00 00 00 e8 97 2d fe ff 48 8b bd 98 fd
```
