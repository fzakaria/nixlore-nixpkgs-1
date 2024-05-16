From: "luftmensch-luftmensch" <luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] material-symbols: unstable-2023-11-17 -> 4.0.0-unstable-2024-05-17
Date: Thu, 16 May 2024 20:35:48 +0000
Message-ID: <312296.c2116132844@nixpkgs.nixlore.dev>
In-Reply-To: <312296@nixpkgs.nixlore.dev>
References: <312296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312296#issuecomment-2116132844
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> nix build .#material-symbols
> tree result/
 result
└──  share
   └──  fonts
      ├──  TTF
      │  ├──  MaterialSymbolsOutlined.ttf
      │  ├──  MaterialSymbolsRounded.ttf
      │  └──  MaterialSymbolsSharp.ttf
      └──  woff2
         ├──  MaterialSymbolsOutlined.woff2
         ├──  MaterialSymbolsRounded.woff2
         └──  MaterialSymbolsSharp.woff2
```
