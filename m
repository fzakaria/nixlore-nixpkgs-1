From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docs: init lib.stringsWithDeps.textClosureList
Date: Tue, 07 Jan 2025 07:21:48 +0000
Message-ID: <369776.rc1905006361@nixpkgs.nixlore.dev>
In-Reply-To: <369776.patch.adbc2b154804@nixpkgs.nixlore.dev>
References: <369776@nixpkgs.nixlore.dev> <369776.patch.adbc2b154804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369776#discussion_r1905006361
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings-with-deps.nix b/lib/strings-with-deps.nix
> @@ -52,10 +52,81 @@ let
> [...]
> +    ```
> +    :::
> +
> +    Common real world usages are:
> +    - Ordering the dependent phases of `system.activationScripts`
> +    - Ordering the dependent phases of `system.userActivationScripts`
> +
> +    For further examples see: [NixOS activation script)(https://nixos.org/manual/nixos/stable/#sec-activation-script)

```suggestion
    For further examples see: [NixOS activation script](https://nixos.org/manual/nixos/stable/#sec-activation-script)
```
