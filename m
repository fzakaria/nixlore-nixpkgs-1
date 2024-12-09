From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maturin: 1.7.5 -> 1.7.8
Date: Mon, 09 Dec 2024 05:39:52 +0000
Message-ID: <363097.c2526979988@nixpkgs.nixlore.dev>
In-Reply-To: <363097@nixpkgs.nixlore.dev>
References: <363097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363097#issuecomment-2526979988
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`0.4.30` looks like a `master` version of `uv`. On `staging` it's `0.5.6`, and that seems to build fine for me:

```
$ nix build --no-link github:NixOS/nixpkgs/pull/363097/head#uv --print-out-paths
/nix/store/l6q9f0rp131wwa0d69ardh12hr56yrsr-uv-0.5.6
```
