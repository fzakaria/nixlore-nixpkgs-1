From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kismet: fix cross compilation
Date: Sat, 23 Dec 2023 01:31:07 +0000
Message-ID: <276038.c1868164691@nixpkgs.nixlore.dev>
In-Reply-To: <276038@nixpkgs.nixlore.dev>
References: <276038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276038#issuecomment-1868164691
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now cross-compile builds run with pkgsCross succeed but native builds with pkgs throw the Python dependency error previously seen with the cross-builds.

This could be the `strictDeps`. Try moving everything python to `nativeBuildInputs`
