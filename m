From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lug-helper: init at 2.18
Date: Sat, 17 Aug 2024 21:58:58 +0000
Message-ID: <331526.rc1720839432@nixpkgs.nixlore.dev>
In-Reply-To: <331526.patch.1a3888a088a0@nixpkgs.nixlore.dev>
References: <331526@nixpkgs.nixlore.dev> <331526.patch.1a3888a088a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331526#discussion_r1720839432
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lug-helper/package.nix b/pkgs/by-name/lu/lug-helper/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +  '';
> +  passthru.updateScript = nix-update-script { };
> +  meta = {
> +    description = "script to manage and optimize star citizen on linux";
> +    longDescription = ''
> +      lug-helper is a script designed to help you manage and optimize star citizen on linux.
> +    '';

```suggestion
```
Not needed since this covers the same information as `meta.description`
