From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sx: add desktop file and providedSessions
Date: Sat, 10 Aug 2024 14:18:03 +0000
Message-ID: <333678.rc1712648799@nixpkgs.nixlore.dev>
In-Reply-To: <333678.patch.2c43dd5d82ad@nixpkgs.nixlore.dev>
References: <333678@nixpkgs.nixlore.dev> <333678.patch.2c43dd5d82ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333678#discussion_r1712648799
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/sx.nix b/nixos/tests/sx.nix
> @@ -0,0 +1,70 @@
> +import ./make-test-python.nix (
> +  { pkgs, lib, ... }:
> +  {
> +    name = "sx";
> +    meta.maintainers = with lib.maintainers; [
> +      figsoda

@figsoda I added you as a maintainer for this test since you also are a maintainer of the module, but I can remove you if you don't want.
