From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/localsend: init
Date: Sat, 13 Jul 2024 14:19:37 +0000
Message-ID: <311189.rc1676832982@nixpkgs.nixlore.dev>
In-Reply-To: <311189.rc1676291303@nixpkgs.nixlore.dev>
References: <311189@nixpkgs.nixlore.dev> <311189.rc1676291303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311189#discussion_r1676832982
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/localsend.nix b/nixos/tests/localsend.nix
> @@ -0,0 +1,21 @@
> [...]
> +  { ... }:
> +  {
> +    name = "localsend";
> +
> +    nodes.machine =
> +      { ... }:
> +      {
> +        imports = [ ./common/x11.nix ];

Oh, I definitely don't see it as a requirement either. Certainly, it's not blocking.
