From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [Backport release-25.05] electron{-source,-bin,-chromedriver}: updates
Date: Fri, 30 May 2025 15:48:58 +0000
Message-ID: <412314.c2922751984@nixpkgs.nixlore.dev>
In-Reply-To: <412314@nixpkgs.nixlore.dev>
References: <412314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412314#issuecomment-2922751984
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The outPaths are literally the same to the ones on master which I've already built:

```
$ nix eval nixpkgs/backport-410869-to-release-25.05#electron_34.outPath
"/nix/store/v1aprmwcm157yrwwjz58ay9jqr7fkq3m-electron-34.5.7"
$ nix eval nixpkgs/master#electron_34.outPath
"/nix/store/v1aprmwcm157yrwwjz58ay9jqr7fkq3m-electron-34.5.7"
$ nix eval nixpkgs/backport-410869-to-release-25.05#electron_35.outPath
"/nix/store/p4kfi6gkj35ljjm2v1vhj58hlm0xa5zf-electron-35.5.0"
$ nix eval nixpkgs/master#electron_35.outPath
"/nix/store/p4kfi6gkj35ljjm2v1vhj58hlm0xa5zf-electron-35.5.0"
$ nix eval nixpkgs/backport-410869-to-release-25.05#electron_36.outPath
"/nix/store/qdvzk014b1dk0d1qp33m7nlj7i74bwnf-electron-36.3.2"
$ nix eval nixpkgs/master#electron_36.outPath
"/nix/store/qdvzk014b1dk0d1qp33m7nlj7i74bwnf-electron-36.3.2"
$ 
```
