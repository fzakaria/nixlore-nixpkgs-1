From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.05] libfprint-focaltech-2808-a658: init at 1.94.4
Date: Sat, 09 Nov 2024 06:12:14 +0000
Message-ID: <354688.c2466072040@nixpkgs.nixlore.dev>
In-Reply-To: <354688@nixpkgs.nixlore.dev>
References: <354688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354688#issuecomment-2466072040
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ gh pr checkout 354688 --force
$ nom build -f default.nix libfprint-focaltech-2808-a658
...
┃ ✔ libfprint-focaltech-2808-a658-1.94.4 ⏱ 1s
┣━━━ Builds          │ Downloads         │ Host
┃        │ ✔ 2 │     │     │       │     │ localhost
┃        │     │     │     │ ↓ 166 │     │ https://cache.nixos.org
┗━ ∑ ⏵ 0 │ ✔ 2 │ ⏸ 0 │ ↓ 0 │ ↓ 166 │ ⏸ 0 │ Finished at 11:34:29 after 1m14s
$ ls -ld result
lrwxrwxrwx - rithvij  9 Nov 11:34 result -> /nix/store/6ykmz2j1yksqajg0qj37aqdc51gn2wwl-libfprint-focaltech-2808-a658-1.94.4
```

Edit: @dvishal485 I don't know how you could test this if you don't use stable. maybe create a [live iso](https://wiki.nixos.org/wiki/Creating_a_NixOS_live_CD) of 24.05 and add this to it and `nix build .#nixosConfigurations.defaultIso.config.system.build.isoImage`

and test it on your hardware?
