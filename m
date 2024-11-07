From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove redundant patches and locks
Date: Thu, 07 Nov 2024 15:59:54 +0000
Message-ID: <354215.c2462607532@nixpkgs.nixlore.dev>
In-Reply-To: <354215@nixpkgs.nixlore.dev>
References: <354215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354215#issuecomment-2462607532
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
pkgs/applications/office/libreoffice/default.nix
262:    ./skip-broken-tests.patch
263:    (./skip-broken-tests- + variant + ".patch")
