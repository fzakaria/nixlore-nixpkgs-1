From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] netbox: 3.7.8 -> 4.1.3
Date: Tue, 22 Oct 2024 23:23:35 +0000
Message-ID: <331750.rc1811557118@nixpkgs.nixlore.dev>
In-Reply-To: <331750.patch.4b9f89c0d1ed@nixpkgs.nixlore.dev>
References: <331750@nixpkgs.nixlore.dev> <331750.patch.4b9f89c0d1ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331750#discussion_r1811557118
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/strawberry-django/default.nix b/pkgs/development/python-modules/strawberry-django/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Strawberry GraphQL Django extension";
> +    homepage = "https://github.com/strawberry-graphql/strawberry-django";
> +    changelog = "https://github.com/strawberry-graphql/strawberry-django/blob/${src.rev}/CHANGELOG.md";
> +    license = lib.licenses.mit;
> +    maintainers = [ ];

We should add some maintainers to the new packages
