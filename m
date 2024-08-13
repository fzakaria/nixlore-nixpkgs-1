From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nmap fails on darwin: liblinear.so.5 not loaded
Date: Tue, 13 Aug 2024 00:00:22 +0000
Message-ID: <333530.c2285095917@nixpkgs.nixlore.dev>
In-Reply-To: <333530@nixpkgs.nixlore.dev>
References: <333530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333530#issuecomment-2285095917
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably related to 271ef65cb88de00e25afabec5e94147de50ebdaa but liblinear is found correctly on Linux:

```
$ ldd /etc/profiles/per-user/fpletz/bin/nmap
[…]
	liblinear.so.5 => /nix/store/7b5d8wikr2b6239w63x58p7bcsjqynmc-liblinear-2.47/lib/liblinear.so.5 (0x0000723047e44000)
[…]
```
