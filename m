From: "tormeh" <tormeh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Freetube
Date: Sun, 29 Oct 2023 13:09:17 +0000
Message-ID: <264075.c1784105081@nixpkgs.nixlore.dev>
In-Reply-To: <264075@nixpkgs.nixlore.dev>
References: <264075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264075#issuecomment-1784105081
X-GitHub-Login: tormeh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryneeverett

> Maybe we could add the patches from [FreeTubeApp/FreeTube#3967](https://github.com/FreeTubeApp/FreeTube/pull/3967)? It looks like they were waiting for a nixos user to test it and eventually gave up on us.

`nix-build -A freetube` fails on this branch, for whatever reason.
