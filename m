From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Correct password option docs and add related tests
Date: Tue, 26 Nov 2024 02:14:47 +0000
Message-ID: <310484.rc1857650273@nixpkgs.nixlore.dev>
In-Reply-To: <310484.rc1856052283@nixpkgs.nixlore.dev>
References: <310484@nixpkgs.nixlore.dev> <310484.rc1856052283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310484#discussion_r1857650273
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/password-option-mutable-override-ordering.nix b/nixos/tests/password-option-mutable-override-ordering.nix
> @@ -0,0 +1,150 @@
> [...]
> +
> +    nodes.machine =
> +      { pkgs, ... }:
> +      {
> +        environment.systemPackages = [ pkgs.shadow ];
> +
> +        users = {
> +          mutableUsers = true;

Done, also deduplicated the login test part.
