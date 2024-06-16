From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libopenmpt: 0.7.7 -> 0.7.8
Date: Sun, 16 Jun 2024 20:22:51 +0000
Message-ID: <319635.c2171866125@nixpkgs.nixlore.dev>
In-Reply-To: <319635@nixpkgs.nixlore.dev>
References: <319635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319635#issuecomment-2171866125
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-319635-3]$ ldd /nix/store/lyahbda8w78wwq3n2abb2jkh2v09qa1p-audacious-4.3.1/lib/audacious/Input/openmpt.so | grep libopenmpt
	libopenmpt.so.0 => /nix/store/lqqcyxvg7ih45zpnsw65hr9l3x14hgwc-libopenmpt-0.7.8/lib/libopenmpt.so.0 (0x00007f70b6c00000)
```

![image](https://github.com/NixOS/nixpkgs/assets/23431373/befb8906-4d41-47d0-9adb-d58067d16941)
