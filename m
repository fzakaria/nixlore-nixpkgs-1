From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.flax: 0.10.1 -> 0.10.2
Date: Mon, 10 Feb 2025 21:27:23 +0000
Message-ID: <357410.c2649278524@nixpkgs.nixlore.dev>
In-Reply-To: <357410@nixpkgs.nixlore.dev>
References: <357410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357410#issuecomment-2649278524
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Side note: to debug meson-python, set 
```
  pypaBuildFlags = [
    "--config-setting=builddir=build"
  ];
```

Reference: https://github.com/mesonbuild/meson-python/issues/246
