From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sticky-notes: init at 0.2.5
Date: Wed, 10 Jul 2024 13:52:50 +0000
Message-ID: <324949.rc1672311115@nixpkgs.nixlore.dev>
In-Reply-To: <324949.rc1667339460@nixpkgs.nixlore.dev>
References: <324949@nixpkgs.nixlore.dev> <324949.rc1667339460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324949#discussion_r1672311115
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/sticky-notes/package.nix b/pkgs/by-name/st/sticky-notes/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +    yarnLock = src + "/yarn.lock";
> +    hash = "sha256-GThcufSAr/VYL9AWFOBY2FDXQZGY5L7TbBdadPh7CAc=";
> +  };
> +
> +  preConfigure = ''
> +    export HOME="$PWD"
> +    yarn config --offline set yarn-offline-mirror $yarnOfflineCache
> +    ${fixup_yarn_lock}/bin/fixup_yarn_lock yarn.lock

```suggestion
    fixup_yarn_lock yarn.lock
```
