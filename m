From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.outlines: 0.0.46 -> 0.1.4
Date: Mon, 25 Nov 2024 23:37:23 +0000
Message-ID: <357313.rc1857475161@nixpkgs.nixlore.dev>
In-Reply-To: <357313.rc1848640430@nixpkgs.nixlore.dev>
References: <357313@nixpkgs.nixlore.dev> <357313.rc1848640430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357313#discussion_r1857475161
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/outlines-core/default.nix b/pkgs/development/python-modules/outlines-core/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    setuptools-scm
> +  ];
> +
> +  dependencies = [
> +    interegular
> +    jsonschema
> +  ];
> +

It's *probably* be fine, but to be on the safe side (and avoid needing to manually pick through what's being used again in the future) I would continue to use what upstream declares
