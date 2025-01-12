From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zipline: init module
Date: Sun, 12 Jan 2025 16:24:27 +0000
Message-ID: <370878.rc1912486612@nixpkgs.nixlore.dev>
In-Reply-To: <370878.patch.c48390017c1f@nixpkgs.nixlore.dev>
References: <370878@nixpkgs.nixlore.dev> <370878.patch.c48390017c1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370878#discussion_r1912486612
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/zipline.nix b/nixos/tests/zipline.nix
> @@ -0,0 +1,48 @@
> [...]
> +    name = "zipline";
> +    meta.maintainers = with lib.maintainers; [ defelo ];
> +
> +    nodes.machine = {
> +      services.zipline = {
> +        enable = true;
> +        settings = {
> +          CORE_HOST = "127.0.0.1";

Shouldn't we set this as a default?
