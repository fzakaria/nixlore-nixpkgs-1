From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omnix: init at 1.0.3
Date: Mon, 17 Mar 2025 21:53:34 +0000
Message-ID: <385761.c2731019875@nixpkgs.nixlore.dev>
In-Reply-To: <385761@nixpkgs.nixlore.dev>
References: <385761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385761#issuecomment-2731019875
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` fails:

```sh
… while calling the 'import' builtin
       >          at /nix/store/aa3ga5hqmr6k2gyhmikm87mcnkb84sxi-source/pkgs/by-name/om/omnix/package.nix:33:9:
       >            32|
       >            33|   env = import "${src}/nix/envs" {
       >              |         ^
       >            34|     inherit
       >
       >        … while realising the context of path '/nix/store/3p76lh7b5aikmmlliyaj2b33lajicv9b-source/nix/envs'
       >
       >        error: path '/nix/store/f0nfgkfxf5azxhc8rkjfn7dczqswv48p-source.drv' is not valid
```
