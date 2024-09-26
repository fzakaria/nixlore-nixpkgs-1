From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ejson: 1.3.3 -> 1.5.2
Date: Thu, 26 Sep 2024 01:40:39 +0000
Message-ID: <341139.rc1776181363@nixpkgs.nixlore.dev>
In-Reply-To: <341139.patch.6bd683fc18be@nixpkgs.nixlore.dev>
References: <341139@nixpkgs.nixlore.dev> <341139.patch.6bd683fc18be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341139#discussion_r1776181363
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ejson/default.nix b/pkgs/development/tools/ejson/default.nix
> @@ -1,39 +1,20 @@
>  { lib, bundlerEnv, ruby, buildGoModule, fetchFromGitHub }:

```suggestion
{ lib, buildGoModule, fetchFromGitHub }:
```
