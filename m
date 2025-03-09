From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] openbao: add module and tests
Date: Sun, 09 Mar 2025 22:11:01 +0000
Message-ID: <386878.rc1986432764@nixpkgs.nixlore.dev>
In-Reply-To: <386878.rc1986315647@nixpkgs.nixlore.dev>
References: <386878@nixpkgs.nixlore.dev> <386878.rc1986315647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386878#discussion_r1986432764
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/openbao.nix b/nixos/tests/openbao.nix
> @@ -0,0 +1,26 @@
> [...]
> +  name = "openbao";
> +  meta = with pkgs.lib.maintainers; {
> +    maintainers = [ brianmay ];
> +  };
> +  nodes.machine =
> +    { pkgs, ... }:
> +    {
> +      environment.systemPackages = [ pkgs.openbao ];

Probably a good idea.
