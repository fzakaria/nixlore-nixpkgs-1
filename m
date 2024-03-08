From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] knock: init at 0.0.2
Date: Fri, 08 Mar 2024 07:34:59 +0000
Message-ID: <294140.rc1517332550@nixpkgs.nixlore.dev>
In-Reply-To: <294140.patch.87cc7dc3e018@nixpkgs.nixlore.dev>
References: <294140@nixpkgs.nixlore.dev> <294140.patch.87cc7dc3e018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294140#discussion_r1517332550
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/knock/package.nix b/pkgs/tools/networking/knock/package.nix
> @@ -0,0 +1,31 @@
> +{ lib, buildGoModule, installShellFiles, fetchFromGitHub }:

One per line will get us simpler diffs in the future.

```suggestion
{ lib
, buildGoModule
, fetchFromGitHub
, installShellFiles
}:
```
