From: "luftmensch-luftmensch" <luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.modernx-zydezu: 0.2.9 -> 0.3.4
Date: Wed, 08 May 2024 09:52:17 +0000
Message-ID: <310064.c2100200998@nixpkgs.nixlore.dev>
In-Reply-To: <310064@nixpkgs.nixlore.dev>
References: <310064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310064#issuecomment-2100200998
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
