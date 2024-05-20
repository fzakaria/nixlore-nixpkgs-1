From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoraxy: init at 3.0.5
Date: Mon, 20 May 2024 20:17:26 +0000
Message-ID: <312849.rc1607233381@nixpkgs.nixlore.dev>
In-Reply-To: <312849.patch.6489c9968b44@nixpkgs.nixlore.dev>
References: <312849@nixpkgs.nixlore.dev> <312849.patch.6489c9968b44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312849#discussion_r1607233381
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoraxy/package.nix b/pkgs/by-name/zo/zoraxy/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +  ...
> +}:
> +buildGoModule rec {
> +  pname = "zoraxy";
> +  version = "3.0.4";

```suggestion
}:

buildGoModule rec {
  pname = "zoraxy";
  version = "3.0.4";

```
