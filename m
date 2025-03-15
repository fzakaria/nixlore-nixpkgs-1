From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wlock: init
Date: Sat, 15 Mar 2025 23:44:16 +0000
Message-ID: <390070.c2727060264@nixpkgs.nixlore.dev>
In-Reply-To: <390070@nixpkgs.nixlore.dev>
References: <390070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390070#issuecomment-2727060264
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @FliegendeWurst,

Thanks for the PR!  It looks like it still fails with the same error:

```console
$ nix run github:nixos/nixpkgs/pull/390070/head#wlock
wlock: getspnam failed, ensure suid & sgid lock
```
