From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib/types: add `record` (simplified submodule)
Date: Sun, 13 Apr 2025 17:40:19 +0000
Message-ID: <334680.rc2041173181@nixpkgs.nixlore.dev>
In-Reply-To: <334680.rc2035246591@nixpkgs.nixlore.dev>
References: <334680@nixpkgs.nixlore.dev> <334680.rc2035246591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334680#discussion_r2041173181
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -211,9 +211,24 @@ merging is handled.
>      definitions cannot be merged. The regular expression is processed
>      using `builtins.match`.
>  
> -## Submodule types {#sec-option-types-submodule}
> +## Record and module types {#sec-option-types-submodule}

I agree records are technically dissimilar to submodules, but I think the usage of modules and records _is_ similar.

I interpret this section of the docs as laying out the available types for scenarios involving sub-options, and scoped/nested config.
