From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/14]_[Backport_release_24.11]_akkoma_3.12.2_?= =?utf-8?q?=E2=86=92_3.15.1?=
Date: Mon, 24 Mar 2025 19:56:59 +0000
Message-ID: <389560.c2749249654@nixpkgs.nixlore.dev>
In-Reply-To: <389560@nixpkgs.nixlore.dev>
References: <389560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389560#issuecomment-2749249654
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 389560`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- akkoma

  :white_check_mark: 2 packages built:

- akkoma-frontends.admin-fe
- akkoma-frontends.akkoma-fe

---
### `aarch64-linux`

  :x: 1 package failed to build:

- akkoma

  :white_check_mark: 2 packages built:

- akkoma-frontends.admin-fe
- akkoma-frontends.akkoma-fe

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- akkoma
- akkoma-frontends.admin-fe

  :white_check_mark: 1 package built:

- akkoma-frontends.akkoma-fe

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- akkoma

  :white_check_mark: 2 packages built:

- akkoma-frontends.admin-fe
- akkoma-frontends.akkoma-fe

---

failure:
```
===> Compiling c_src/syslog_drv.c
===>
===> Linking priv/syslog_drv.so
===> Running hooks for {pc,compile} with configuration:
===>    {provider_hooks, []}.
===>    {post_hooks, []}.
===>    {post_hooks, []}.
===> Missing artifact /build/source/_build/prod/lib/syslog/priv/syslog_drv.so
===> Missing artifact priv/syslog_drv.so
==> pleroma
** (Mix) Could not compile dependency :syslog, "/nix/store/a94g4jcjka32l9jnadzwjl4zcs1blcwn-rebar3-with-plugins-3.24.0/bin/rebar3 bare compile --paths /build/s>
```
