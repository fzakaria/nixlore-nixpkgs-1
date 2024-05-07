From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nats-surveyor: init at 0.5.4
Date: Tue, 07 May 2024 07:24:46 +0000
Message-ID: <308205.rc1591938736@nixpkgs.nixlore.dev>
In-Reply-To: <308205.patch.9111146e6171@nixpkgs.nixlore.dev>
References: <308205@nixpkgs.nixlore.dev> <308205.patch.9111146e6171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308205#discussion_r1591938736
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nats-surveyor/package.nix b/pkgs/by-name/na/nats-surveyor/package.nix
> @@ -0,0 +1,29 @@
> +{ lib, buildGoModule, fetchFromGitHub, }:

```suggestion
{ lib, buildGoModule, fetchFromGitHub }:
```
The last comma is not needed.
