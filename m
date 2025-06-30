From: "hellodword" <hellodword@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: Fix MinGW Build
Date: Mon, 30 Jun 2025 14:42:03 +0000
Message-ID: <421265.c3019435559@nixpkgs.nixlore.dev>
In-Reply-To: <421265@nixpkgs.nixlore.dev>
References: <421265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421265#issuecomment-3019435559
X-GitHub-Login: hellodword
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```shell
nix build .#pkgsCross.mingwW64.libxml2
nix build .#pkgsCross.mingw32.libxml2
```
