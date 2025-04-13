From: "ilarvne" <ilarvne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goldboot: init at 0.0.10
Date: Sun, 13 Apr 2025 20:59:51 +0000
Message-ID: <387127.rc2041210613@nixpkgs.nixlore.dev>
In-Reply-To: <387127.patch.d28aef0ba96b@nixpkgs.nixlore.dev>
References: <387127@nixpkgs.nixlore.dev> <387127.patch.d28aef0ba96b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387127#discussion_r2041210613
X-GitHub-Login: ilarvne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goldboot/package.nix b/pkgs/by-name/go/goldboot/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-NF0Fj+r6qWcM4VEIm1fzveZuz6MIaG32Z+zBfSMC/t4=";
> +  doInstallCheck = true;
> +  nativeInstallCheck = [ versionCheckHook ];
> +
> +  meta = {
> +    mainProgram = "goldboot";
> +    description = "Immutable infrastructure for the desktop!";

```suggestion
    description = "Immutable infrastructure for the desktop";
```
See [README.md#meta-attributes](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes)
> Not end with a period (or any punctuation for that matter).
