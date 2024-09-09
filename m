From: "Daru-san" <Daru-san@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtscrcpy: init at 2.2.1
Date: Mon, 09 Sep 2024 17:17:13 +0000
Message-ID: <340257.c2338655217@nixpkgs.nixlore.dev>
In-Reply-To: <340257@nixpkgs.nixlore.dev>
References: <340257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340257#issuecomment-2338655217
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is an issue preventing the build from happening, it affects my system and github CI. Apparently the submodule `QtScrcpyCore`, from the repo https://github.com/barry-ran/QtScrcpyCore cannot be cloned, giving this error
```
┃        > Cloning into '/nix/store/dkb5z7p60vy3l52lv42i5jiib374skyb-source/QtScrcpy/QtScrcpyCore'...
┃        > error: cannot run ssh: No such file or directory
┃        > fatal: unable to fork
┃        > fatal: clone of 'git@github.com:barry-ran/QtScrcpyCore.git' into submodule path '/nix/store/dkb5z7p60vy3l52lv42i5jiib374skyb-source/QtScrcpy/QtScrcpyCore' fail…
┃        > Failed to clone 'QtScrcpy/QtScrcpyCore'. Retry scheduled
┃        > Cloning into '/nix/store/dkb5z7p60vy3l52lv42i5jiib374skyb-source/QtScrcpy/QtScrcpyCore'...
┃        > error: cannot run ssh: No such file or directory
┃        > fatal: unable to fork
┃        > fatal: clone of 'git@github.com:barry-ran/QtScrcpyCore.git' into submodule path '/nix/store/dkb5z7p60vy3l52lv42i5jiib374skyb-source/QtScrcpy/QtScrcpyCore' fail…
┃        > Failed to clone 'QtScrcpy/QtScrcpyCore' a second time, aborting
┃        For full logs, run 'nix log /nix/store/nfa9swir54ydyv38f3c2yrvfgb1zki8w-source.drv'.
```
