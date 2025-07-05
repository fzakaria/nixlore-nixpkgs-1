From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems.examples: Add rust.rustcTarget for ppc64-elfv1
Date: Sat, 05 Jul 2025 19:10:55 +0000
Message-ID: <422748.rc2187631130@nixpkgs.nixlore.dev>
In-Reply-To: <422748.patch.b01e0f3ae5ae@nixpkgs.nixlore.dev>
References: <422748@nixpkgs.nixlore.dev> <422748.patch.b01e0f3ae5ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422748#discussion_r2187631130
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -23,6 +23,7 @@ rec {
>  
>    ppc64-elfv1 = {
>      config = "powerpc64-unknown-linux-gnuabielfv1";
> +    rust.rustcTarget = "powerpc64-unknown-linux-gnu";

Should the same be added for elfv2?
