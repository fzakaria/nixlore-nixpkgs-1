From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/systemd: link user-generators
Date: Sun, 02 Jun 2024 20:12:12 +0000
Message-ID: <316168.rc1623645484@nixpkgs.nixlore.dev>
In-Reply-To: <316168.patch.0133e21626dc@nixpkgs.nixlore.dev>
References: <316168@nixpkgs.nixlore.dev> <316168.patch.0133e21626dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316168#discussion_r1623645484
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/podman/default.nix b/nixos/tests/podman/default.nix
> @@ -1,5 +1,22 @@
>  import ../make-test-python.nix (
> -  { pkgs, lib, ... }: {
> +  { pkgs, lib, ... }:

I'm not too deep into podman internals, but fair enough. Do we maybe have another, "more common" user generators that would now work (and previosuly didn't)?

Some quick googling only mentioned `xdg-autostart-generator`, and I have no clue if this currently works (or not), and how…
