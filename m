From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: erofs-utils 1.7 is broken
Date: Mon, 16 Oct 2023 11:44:56 +0000
Message-ID: <261394.c1764293541@nixpkgs.nixlore.dev>
In-Reply-To: <261394@nixpkgs.nixlore.dev>
References: <261394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261394#issuecomment-1764293541
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see this when building a /nix/store image. With 1.7 I get the following. With 1.6 everything is ok.

```console
[admin@nixos:~]$ du -d1 /nix/store > /dev/null
[   24.768545] erofs: (device sda3): erofs_read_inode: bogus i_mode (0) @ nid 0
du: cannot access '/nix/store/dk5vk3c9zknbjzzxmiglzv46qgv32gb0-tzdata-2023c/share/zoneinfo/Brazil/Acre': Structure needs cleaning
[   24.772263] erofs: (device sda3): erofs_read_inode: bogus i_mode (0) @ nid 0
du: cannot access '/nix/store/dk5vk3c9zknbjzzxmiglzv46qgv32gb0-tzdata-2023c/share/zoneinfo/Brazil/DeNoronha': Structure needs cleaning
[   24.777193] erofs: (device sda3): erofs_read_inode: bogus i_mode (0) @ nid 0
du: cannot access '/nix/store/dk5vk3c9zknbjzzxmiglzv46qgv32gb0-tzdata-2023c/share/zoneinfo/Brazil/East': Structure needs cleaning
```
