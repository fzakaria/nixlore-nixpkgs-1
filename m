From: "luftmensch-luftmensch" <luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.modernx-zydezu: 0.3.4 -> 0.3.5
Date: Sat, 25 May 2024 08:28:36 +0000
Message-ID: <314535.c2131125445@nixpkgs.nixlore.dev>
In-Reply-To: <314535@nixpkgs.nixlore.dev>
References: <314535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314535#issuecomment-2131125445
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
