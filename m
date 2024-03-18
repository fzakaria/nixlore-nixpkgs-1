From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpv-osc-modern, modernx, modernx-zydezu: init
Date: Mon, 18 Mar 2024 07:18:23 +0000
Message-ID: <296835.c2003082270@nixpkgs.nixlore.dev>
In-Reply-To: <296835@nixpkgs.nixlore.dev>
References: <296835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296835#issuecomment-2003082270
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ nix build .#mpvScripts.mpv-osc-modern
❯ tree result/
 result
└──  share
   ├──  fonts
   │  └──  Material-Design-Iconic-Font.ttf
   └──  mpv
      └──  scripts
         └──  modern.lua
```

```
❯ nix build .#mpvScripts.modernx
❯ tree result/
 result
└──  share
   ├──  fonts
   │  └──  Material-Design-Iconic-Font.ttf
   └──  mpv
      └──  scripts
         └──  modernx.lua
```

```
❯ nix build .#mpvScripts.modernx-zydezu
❯ tree result/
 result
└──  share
   ├──  fonts
   │  ├──  Material-Design-Iconic-Font.ttf
   │  └──  Material-Design-Iconic-Round.ttf
   └──  mpv
      └──  scripts
         └──  modernx.lua
```
