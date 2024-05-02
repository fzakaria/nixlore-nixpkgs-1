From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vis: 0.8 -> 0.9
Date: Thu, 02 May 2024 09:23:18 +0000
Message-ID: <308421.c2089997724@nixpkgs.nixlore.dev>
In-Reply-To: <308421@nixpkgs.nixlore.dev>
References: <308421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308421#issuecomment-2089997724
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that default theme changed:
```sh
$ ls -la /nix/store/qg3qiv4sppwj178sr0v8jpnj32wq98pb-vis-0.8/share/vis/themes/
total 32
dr-xr-xr-x  8 root  wheel   256 Jan  1  1970 ./
dr-xr-xr-x  9 root  wheel   288 Jan  1  1970 ../
-r--r--r--  1 root  wheel  1401 Jan  1  1970 dark-16.lua
lrwxr-xr-x  1 root  wheel    11 Jan  1  1970 default-16.lua@ -> dark-16.lua
lrwxr-xr-x  1 root  wheel    11 Jan  1  1970 default-256.lua@ -> zenburn.lua
-r--r--r--  1 root  wheel  1403 Jan  1  1970 light-16.lua
-r--r--r--  1 root  wheel  2388 Jan  1  1970 solarized.lua
-r--r--r--  1 root  wheel  1432 Jan  1  1970 zenburn.lua
$ ls -la /nix/store/n32h38lmki87333kxbqnr40vgy6p2a82-vis-0.9/share/vis/themes/
total 16
dr-xr-xr-x 6 root wheel  192 Jan  1  1970 .
dr-xr-xr-x 9 root wheel  288 Jan  1  1970 ..
-r--r--r-- 1 root wheel 4667 Jan  1  1970 base-16.lua
lrwxr-xr-x 1 root wheel   11 Jan  1  1970 default.lua -> base-16.lua
-r--r--r-- 1 root wheel 2388 Jan  1  1970 solarized.lua
-r--r--r-- 1 root wheel 1480 Jan  1  1970 zenburn.lua
```

See https://github.com/martanne/vis/pull/1154
