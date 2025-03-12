From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.YankRing-vim: remove sourceRoot to fix build
Date: Wed, 12 Mar 2025 15:22:25 +0000
Message-ID: <389256.r2678928565@nixpkgs.nixlore.dev>
In-Reply-To: <389256@nixpkgs.nixlore.dev>
References: <389256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389256#pullrequestreview-2678928565
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Great work!

```
# master
dr-xr-xr-x    - root  1 Jan  1970 /nix/store/c8z000i5jrbl1d75hw6v4jgcy47zy0mr-vimplugin-YankRing.vim-2015-07-29
.r--r--r-- 1.3k root  1 Jan  1970 ├── .attrs.json
.r--r--r-- 1.6k root  1 Jan  1970 ├── .attrs.sh
.r--r--r-- 4.6k root  1 Jan  1970 ├── env-vars
dr-xr-xr-x    - root  1 Jan  1970 └── source
dr-xr-xr-x    - root  1 Jan  1970     ├── doc
.r--r--r--  80k root  1 Jan  1970     │   └── yankring.txt
dr-xr-xr-x    - root  1 Jan  1970     ├── plugin
.r--r--r-- 100k root  1 Jan  1970     │   └── yankring.vim
.r--r--r-- 6.4k root  1 Jan  1970     └── README
# this pr
dr-xr-xr-x    - root  1 Jan  1970 /nix/store/2kraqvi7hmivrrpfhqig128x3i42c9g9-vimplugin-YankRing.vim-2015-07-29
dr-xr-xr-x    - root  1 Jan  1970 ├── doc
.r--r--r-- 2.0k root  1 Jan  1970 │   ├── tags
.r--r--r--  80k root  1 Jan  1970 │   └── yankring.txt
dr-xr-xr-x    - root  1 Jan  1970 ├── plugin
.r--r--r-- 100k root  1 Jan  1970 │   └── yankring.vim
.r--r--r-- 6.4k root  1 Jan  1970 └── README
```
Though, the commit message and PR title should be `vimPlugins.YankRing-vim: remove sourceRoot to fix build`
