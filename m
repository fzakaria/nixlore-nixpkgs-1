From: "benys" <benys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/etc-overlay: make the etc overlay compatible with nixos-enter and nixos-install
Date: Mon, 16 Dec 2024 18:22:57 +0000
Message-ID: <364239.c2546337303@nixpkgs.nixlore.dev>
In-Reply-To: <364239@nixpkgs.nixlore.dev>
References: <364239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364239#issuecomment-2546337303
X-GitHub-Login: benys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@r-vdp:
1) I didn't have a "Secret enabled" configuration for new machine. Now it works ok....
2)  I use your repo and I discovered this folders in root:
```
󰈺 ➜ ls -la /
drwxr-xr-x - root 16 gru 18:56 .rw-etc
drwxr-xr-x - root 16 gru 18:56 bin
drwx------ - root  1 sty  1970 boot
drwxr-xr-x - root 16 gru 18:56 dev
drwxr-xr-x - root 16 gru 18:56 etc
drwxr-xr-x - root 16 gru 18:56 home
drwxr-xr-x - root 16 gru 18:56 lib
drwxr-xr-x - root 16 gru 18:56 lib64
drwxr-xr-x - root 27 kwi 16:55 nix
drwx--x--x - root 16 gru 19:15 opt
dr-xr-xr-x - root 16 gru 18:56 proc
drwxr-x--- - root 16 gru 18:56 root
drwxr-xr-x - root 16 gru 19:15 run
drwxr-xr-x - root 16 gru 18:56 srv
dr-xr-xr-x - root 16 gru 19:21 sys
drwxrwxrwt - root 16 gru 19:20 tmp
drwxr-xr-x - root 16 gru 18:56 usr
drwxr-xr-x - root 16 gru 18:56 var
drwxr-xr-x - root 16 gru 18:56 vol
```
It is normal to see .rw-etc folder?
