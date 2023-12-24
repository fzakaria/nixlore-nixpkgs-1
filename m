From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sigal: 2.3 -> 2.4
Date: Sun, 24 Dec 2023 01:37:48 +0000
Message-ID: <274590.c1868408689@nixpkgs.nixlore.dev>
In-Reply-To: <274590@nixpkgs.nixlore.dev>
References: <274590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274590#issuecomment-1868408689
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Succeeds with ffmpeg from 23.05:
```console
$ nix run github:nixos/nixpkgs/release-23.05#ffmpeg -- \
    -i <(curl -sL 'https://github.com/saimn/sigal/raw/main/tests/sample/pictures/video/example%20video.ogv') \
    -y -crf 23 -strict -2 example\ video.mp4
...
$ echo $?
0
```
