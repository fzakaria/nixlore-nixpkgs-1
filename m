From: "luftmensch-luftmensch" <luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.modernx-zydezu: 0.3.5 -> 0.3.5.5
Date: Sun, 26 May 2024 07:51:31 +0000
Message-ID: <314786.c2132118523@nixpkgs.nixlore.dev>
In-Reply-To: <314786@nixpkgs.nixlore.dev>
References: <314786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314786#issuecomment-2132118523
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
>  nix build .#mpvScripts.modernx-zydezu
> tree result/
 result
└──  share
   ├──  fonts
   │  ├──  Material-Design-Iconic-Font.ttf
   │  └──  Material-Design-Iconic-Round.ttf
   └──  mpv
      └──  scripts
         └──  modernx.lua
```
Tested also with

```
mpv --load-scripts --script=./result/share/mpv/scripts/modernx.lua /path/to/file
```
