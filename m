From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-jdk: fix with structured attrs
Date: Thu, 17 Jul 2025 18:44:35 +0000
Message-ID: <425529.rc2214044641@nixpkgs.nixlore.dev>
In-Reply-To: <425529.rc2212212113@nixpkgs.nixlore.dev>
References: <425529@nixpkgs.nixlore.dev> <425529.rc2212212113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425529#discussion_r2214044641
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/jetbrains-jdk/17.nix b/pkgs/development/compilers/jetbrains-jdk/17.nix

can you check that your checkout of this PR was up to date ? (ie commit 0bfaccdde33f5d7783372fc97d84de915d1d2e75 )
I get a different derivation from you, and mine builds.
```

$  nix-instantiate -A jetbrains.jdk
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/yic5cxf7r71dakfd8c8h3nmirq81sgwd-jetbrains-jdk-jcef-21.0.6-b895.109.drv
$  nix-build -A jetbrains.jdk
/nix/store/gl7nsv9a75wzji9g0fd1yc1mbi8pvpln-jetbrains-jdk-jcef-21.0.6-b895.109
 ```
