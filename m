From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotestsum: 1.10.1 -> 1.11.0
Date: Tue, 30 Apr 2024 22:16:09 +0000
Message-ID: <307844.rc1585602790@nixpkgs.nixlore.dev>
In-Reply-To: <307844.patch.d47c917fb427@nixpkgs.nixlore.dev>
References: <307844@nixpkgs.nixlore.dev> <307844.patch.d47c917fb427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307844#discussion_r1585602790
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gotestsum/default.nix b/pkgs/development/tools/gotestsum/default.nix
> @@ -2,37 +2,39 @@
>    lib,
>    fetchFromGitHub,
>    buildGoModule,
> -}:
> -buildGoModule rec {
> -  pname = "gotestsum";
> -  version = "1.10.1";
> +}: let

is the file-wide reformat from the rfc formatter?
If we do this, will we get rid of the file-wide indent?
```suggestion
}: 
let
```
