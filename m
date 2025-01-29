From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autotier: init at 1.2.0, lib45d: init at 0.3.6, nixos/autotierfs: init module
Date: Wed, 29 Jan 2025 12:13:51 +0000
Message-ID: <335846.rc1933772690@nixpkgs.nixlore.dev>
In-Reply-To: <335846.patch.9c4822421b23@nixpkgs.nixlore.dev>
References: <335846@nixpkgs.nixlore.dev> <335846.patch.9c4822421b23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335846#discussion_r1933772690
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autotier/package.nix b/pkgs/by-name/au/autotier/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +    install -Dm755 -t $out/etc/autotier.conf doc/autotier.conf.template
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/45Drives/autotier";
> +    description = "A passthrough FUSE filesystem that intelligently moves files between storage tiers based on frequency of use, file age, and tier fullness.";

```suggestion
    description = "Passthrough FUSE filesystem that intelligently moves files between storage tiers based on frequency of use, file age, and tier fullness.";
```

From the `pkgs` [contributing guide](https://github.com/NixOS/nixpkgs/blob/ed6df6acb573f241782528f019e8510d6965c5ba/pkgs/README.md#meta-attributes)

> - `meta.description` must:
>   - [...]
>   - Not start with the definite or an indefinite article.
