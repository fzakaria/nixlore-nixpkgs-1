From: "lasers" <lasers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryujinx: 1.1.1102 -> 1.1.1154
Date: Tue, 09 Jan 2024 07:35:53 +0000
Message-ID: <278605.c1882545264@nixpkgs.nixlore.dev>
In-Reply-To: <278605@nixpkgs.nixlore.dev>
References: <278605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278605#issuecomment-1882545264
X-GitHub-Login: lasers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More information.

If I launched `Ryujinx.desktop`, I get this...

![image](https://github.com/NixOS/nixpkgs/assets/852504/f9671a1b-4136-4ea4-8492-23523252f909)

```shell
❯ realpath (which Ryujinx)
/nix/store/hph0ciwb2lxmnvhgp6ks1n9nyhqb09f6-ryujinx-1.1.1102/bin/Ryujinx
```
```shell
❯ tree /nix/store/hph0ciwb2lxmnvhgp6ks1n9nyhqb09f6-ryujinx-1.1.1102/bin/
/nix/store/hph0ciwb2lxmnvhgp6ks1n9nyhqb09f6-ryujinx-1.1.1102/bin/
├── Ryujinx
├── Ryujinx.Ava
├── Ryujinx.Headless.SDL2
└── ryujinx -> Ryujinx

1 directory, 4 files
```
No `Ryujinx.sh` in bin.
