From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] darwin: set the minimum version to macOS 11.3; nixos/doc/rl-2505: announce macOS version support policy
Date: Sat, 09 Nov 2024 23:26:26 +0000
Message-ID: <352129.rc1835546420@nixpkgs.nixlore.dev>
In-Reply-To: <352129.patch.ab0a6abbf9b6@nixpkgs.nixlore.dev>
References: <352129@nixpkgs.nixlore.dev> <352129.patch.ab0a6abbf9b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352129#discussion_r1835546420
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/file_cmds/package.nix b/pkgs/os-specific/darwin/apple-source-releases/file_cmds/package.nix
> @@ -1,11 +1,9 @@
>  {
>    lib,
>    apple-sdk,
> -  apple-sdk_11,

file_cmds is failing to build for me due to being unable to find the `sha.h` header.
