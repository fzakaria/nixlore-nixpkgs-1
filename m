From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Wed, 05 Mar 2025 23:00:31 +0000
Message-ID: <372170.rc1982307530@nixpkgs.nixlore.dev>
In-Reply-To: <372170.patch.1f4e47626931@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev> <372170.patch.1f4e47626931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#discussion_r1982307530
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/modular-services.md b/nixos/doc/manual/development/modular-services.md
> @@ -0,0 +1,91 @@
> [...]
> +
> +The `submodule` is pre-loaded with two modules:
> +- a generic module that is intended to be portable
> +- a module with systemd-specific options, whose values or defaults derive from the generic module's option values.
> +
> +So note that the default value of `system.services.<name>` is not a complete service. It requires that the user provide a value, and this is typically done by importing a module. For example:
> +
> +

That examples are closed by default is a skin issue, not a semantic issue. No one forces us to fold examples into `` tags.
