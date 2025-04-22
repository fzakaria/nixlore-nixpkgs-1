From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php81Extensions.ctype: fix build
Date: Tue, 22 Apr 2025 18:02:28 +0000
Message-ID: <400894.c2822084099@nixpkgs.nixlore.dev>
In-Reply-To: <400894@nixpkgs.nixlore.dev>
References: <400894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400894#issuecomment-2822084099
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`-f` flag suppresses an error and returns 0 if file doesn't exist

```
[piotr@thinkpad-x1-g3:~/projects/opensource/nixos-nixpkgs]$ rm  /tmp/blastsata
rm: cannot remove '/tmp/blastsata': No such file or directory

[piotr@thinkpad-x1-g3:~/projects/opensource/nixos-nixpkgs]$ rm -f /tmp/blastsata

[piotr@thinkpad-x1-g3:~/projects/opensource/nixos-nixpkgs]$ 
```
