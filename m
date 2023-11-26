From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gevent: 22.10.2 -> 23.9.1
Date: Sun, 26 Nov 2023 10:42:19 +0000
Message-ID: <270019.c1826748387@nixpkgs.nixlore.dev>
In-Reply-To: <270019@nixpkgs.nixlore.dev>
References: <270019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270019#issuecomment-1826748387
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review failed :cry: :

```
[...]
$ nom build --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/bf/.cache/nixpkgs-review/pr-270019/build.nix
error: syntax error, unexpected IF, expecting ID or OR_KW or DOLLAR_CURLY or '"'

       at /home/bf/.cache/nixpkgs-review/pr-270019/build.nix:16590:21:

        16589|     haskellPackages."if-instance"
        16590|     haskellPackages.if."doc"
             |                     ^
        16591|     haskellPackages."iff"
┏━ 1 Errors: 
┃ error: syntax error, unexpected IF, expecting ID or OR_KW or DOLLAR_CURLY or '"'
┃ 
┃        at /home/bf/.cache/nixpkgs-review/pr-270019/build.nix:16590:21:
┃ 
┃         16589|     haskellPackages."if-instance"
┃         16590|     haskellPackages.if."doc"
┃              |                     ^
┃         16591|     haskellPackages."iff"
┣━━━                                                            
┗━ ∑︎ ⚠︎ Exited with 1 errors reported by nix at 11:40:39 after 0s
```
