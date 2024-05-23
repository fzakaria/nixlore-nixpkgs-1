From: "luftmensch-luftmensch" <luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heptabase: init at 1.35.3
Date: Thu, 23 May 2024 08:30:08 +0000
Message-ID: <313918.c2126531865@nixpkgs.nixlore.dev>
In-Reply-To: <313918@nixpkgs.nixlore.dev>
References: <313918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313918#issuecomment-2126531865
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> nix build .#heptabase
> tree result/
 result
├──  bin
│  └──  heptabase -> /nix/store/7d3lag5j5ipj3z8ifp6y3k2441x58lxp-heptabase-1.32.13-bwrap
└──  share
   ├──  applications
   │  └──  project-meta.desktop
   └──  icons
      └──  hicolor
         └──  0x0
            └──  apps
               └──  project-meta.png
```
