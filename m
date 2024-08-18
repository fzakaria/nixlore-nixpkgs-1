From: "s0me1newithhand7s" <s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _64gram: 1.1.31 -> 1.1.34 and disable self update
Date: Sun, 18 Aug 2024 20:19:58 +0000
Message-ID: <335448.c2295378919@nixpkgs.nixlore.dev>
In-Reply-To: <335448@nixpkgs.nixlore.dev>
References: <335448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335448#issuecomment-2295378919
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```Shell
-- Configuring incomplete, errors occurred!
note: keeping build directory '/tmp/nix-build-64gram-1.1.34.drv-0/build'
error: builder for '/nix/store/zadqdqgivfschx0h6dbfnzwiclxqd5zf-64gram-1.1.34.drv' failed with exit code 1;
       last 10 log lines:
       >
       >     adaConfig.cmake
       >     ada-config.cmake
       >
       >   Add the installation prefix of "ada" to CMAKE_PREFIX_PATH or set "ada_DIR"
       >   to a directory containing one of the above files.  If "ada" provides a
       >   separate development package or SDK, be sure it has been installed.
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run 'nix log /nix/store/zadqdqgivfschx0h6dbfnzwiclxqd5zf-64gram-1.1.34.drv'.
```
erm..
