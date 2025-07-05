From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sing-box: apply migrations in tests
Date: Sat, 05 Jul 2025 06:44:35 +0000
Message-ID: <422625.rc2186888574@nixpkgs.nixlore.dev>
In-Reply-To: <422625.patch.05a9ddb0a50b@nixpkgs.nixlore.dev>
References: <422625@nixpkgs.nixlore.dev> <422625.patch.05a9ddb0a50b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422625#discussion_r2186888574
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/sing-box.nix b/nixos/tests/sing-box.nix
> @@ -474,17 +481,17 @@ in
> [...]
>              ];
>              route = {
> +              default_interface = "eth1";
>                final = "outbound:direct";
>                rules = [
> +                {
> +                  action = "sniff";
> +                }

Related sniff = true shall be removed.
