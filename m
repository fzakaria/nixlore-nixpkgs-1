From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librime-lua: init at 0-unstable-2024-05-19
Date: Sun, 14 Jul 2024 07:19:55 +0000
Message-ID: <326836.rc1677054630@nixpkgs.nixlore.dev>
In-Reply-To: <326836.rc1677053383@nixpkgs.nixlore.dev>
References: <326836@nixpkgs.nixlore.dev> <326836.rc1677053383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326836#discussion_r1677054630
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librime/default.nix b/pkgs/development/libraries/librime/default.nix
> @@ -1,5 +1,5 @@
>  { lib, stdenv, fetchFromGitHub, cmake, boost, glog, leveldb, marisa, opencc,
> -  yaml-cpp, gtest, capnproto, pkg-config, plugins ? [ ] }:
> +  yaml-cpp, gtest, capnproto, pkg-config, librime-lua, plugins ? [ librime-lua ] }:

Removing the first `librime-lua` causes an error:

```console
error: undefined variable 'librime-lua'
```
