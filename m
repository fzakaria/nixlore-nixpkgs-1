From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epson-escpr: 1.7.20 -> 1.8.6
Date: Fri, 03 Jan 2025 05:04:27 +0000
Message-ID: <369304.c2568698080@nixpkgs.nixlore.dev>
In-Reply-To: <369304@nixpkgs.nixlore.dev>
References: <369304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369304#issuecomment-2568698080
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry, I have no idea how string manipulation works in bash. It's way too many `%`s and `{{/#}}` and `^@^` for me to make any sense of it.

Still, what an opportunity for me to shill for `fish`:
```console
$ echo $src
/nix/store/0hgdbqr3hr696wsbdmdczikllmpcb5p8-epson-inkjet-printer-escpr-1.8.6.tar.gz
$ string sub -s 45 $src | string replace '.tar.gz' ''
epson-inkjet-printer-escpr-1.8.6
```
