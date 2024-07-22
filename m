From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages: migrate code generation to use JSON
Date: Mon, 22 Jul 2024 09:22:51 +0000
Message-ID: <328272.c2242492972@nixpkgs.nixlore.dev>
In-Reply-To: <328272@nixpkgs.nixlore.dev>
References: <328272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328272#issuecomment-2242492972
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > That may be suboptimal because it will potentially cause spurious GIt conflicts. You probably want at least one line per package.
> 
> Good point, switched to pretty output.

Don't know if there's a problem between the keyboard and the chair, but I'm getting the whole package set twice, all packages are listed as broken with the ".1" string appended, still:

```
    "zyp": {
        "version": "0.11-1",
        "sha256": "0gqds43ivbsi4770nxj5sf4mp51m410svnap0v1rh8vlk3gkb3l9",
        "depends": [
            "Kendall"
        ]
    },
    "zzlite": {
        "version": "0.1.2",
        "sha256": "0vi1slx2s4r5zf82lazqv0c3m12xq73wlgsbz6af4y00h0bkr3ps",
        "depends": [
            "httr",
            "jsonlite"
        ]
    },
    "A3.1": {
        "name": "A3",
        "version": "1.0.0",
        "sha256": "017hq9pjsv1h9i7cqk5cfx27as54shlhdsdvr6jkhb8jfkpdb6cw",
        "depends": [
            "pbapply",
            "xtable"
        ],
        "broken": true
    },
    "AATtools.1": {
        "name": "AATtools",
        "version": "0.0.2",
        "sha256": "10adwxyqnbjw2a0pxrp4qbs68fn2bdxwcbaqmvx5xfgrj4skl68z",
        "depends": [
            "doParallel",
            "dplyr",
            "foreach",
            "magrittr"
        ],
        "broken": true
    },

```
