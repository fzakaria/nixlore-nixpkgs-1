From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubihsm-shell: fix linking to pcsclite.h
Date: Tue, 13 Aug 2024 07:02:47 +0000
Message-ID: <334216.c2285492223@nixpkgs.nixlore.dev>
In-Reply-To: <334216@nixpkgs.nixlore.dev>
References: <334216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334216#issuecomment-2285492223
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm reading this as a header file in pcsclite.dev failing to find another header in that package

Interesting, yet I can see them side-by-side in the nix store, any idea how that might get resolved? 

```
❯ ls -la /nix/store/rr2bj6yaa3xn23bakcrhsz756vawyzb0-pcsclite-2.2.3-dev/include/PCSC
.r--r--r-- 5.4k root root  1 Jan  1970 debuglog.h
.r--r--r--  31k root root  1 Jan  1970 ifdhandler.h
.r--r--r--  16k root root  1 Jan  1970 pcsclite.h
.r--r--r--  16k root root  1 Jan  1970 reader.h
.r--r--r-- 4.2k root root  1 Jan  1970 winscard.h
.r--r--r-- 3.1k root root  1 Jan  1970 wintypes.h
```
