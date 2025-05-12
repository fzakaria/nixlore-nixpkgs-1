From: "v-ji" <v-ji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] megatools: 1.11.1 -> 1.11.4
Date: Mon, 12 May 2025 14:37:07 +0000
Message-ID: <380603.c2872838700@nixpkgs.nixlore.dev>
In-Reply-To: <380603@nixpkgs.nixlore.dev>
References: <380603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380603#issuecomment-2872838700
X-GitHub-Login: v-ji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@musjj I’ve updated the package to `1.11.4`. I’m a bit hesitant, though, because upstream has not updated the version string in the `meson.build` file or the `NEWS` file ([see git log](https://xff.cz/git/megatools/log/)). The binary thus also reports the wrong version:
```
$ ./result/bin/megadl --version
megatools 1.11.3 - command line tools for Mega.nz

Written by Ondrej Jirman <megi@xff.cz>, 2013-2025
Go to https://xff.cz/megatools/ for more information
```
