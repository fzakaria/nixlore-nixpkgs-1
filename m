From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Seafile: 10.0.1 -> 11.0.12
Date: Thu, 04 Jul 2024 16:22:36 +0000
Message-ID: <318727.rc1665897112@nixpkgs.nixlore.dev>
In-Reply-To: <318727.rc1665268615@nixpkgs.nixlore.dev>
References: <318727@nixpkgs.nixlore.dev> <318727.rc1665268615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318727#discussion_r1665897112
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/djangosaml2/default.nix b/pkgs/development/python-modules/djangosaml2/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Django SAML2 Service Provider based on pySAML2";
> +    homepage = "https://github.com/IdentityPython/djangosaml2";
> +    changelog =
> +      "https://github.com/IdentityPython/djangosaml2/blob/v${version}/CHANGES";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ ];

@melvyn2 if you don't want to maintain this, you can add me. seems like a simple package
