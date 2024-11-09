From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otadump: init at 0.1.2
Date: Sat, 09 Nov 2024 21:53:09 +0000
Message-ID: <329129.rc1835533596@nixpkgs.nixlore.dev>
In-Reply-To: <329129.patch.9bdb97c052d5@nixpkgs.nixlore.dev>
References: <329129@nixpkgs.nixlore.dev> <329129.patch.9bdb97c052d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329129#discussion_r1835533596
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otadump/package.nix b/pkgs/by-name/ot/otadump/package.nix
> @@ -0,0 +1,35 @@
> +{ lib, fetchFromGitHub, rustPlatform, pkg-config, protobuf, lzma }:

```suggestion
{ lib, fetchFromGitHub, rustPlatform, pkg-config, protobuf, xz }:
```
same below
