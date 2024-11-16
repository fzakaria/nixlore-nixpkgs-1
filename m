From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esp-generate: init at 0.1.0
Date: Sat, 16 Nov 2024 01:18:37 +0000
Message-ID: <356173.rc1844743118@nixpkgs.nixlore.dev>
In-Reply-To: <356173.patch.e366fef2f1e6@nixpkgs.nixlore.dev>
References: <356173@nixpkgs.nixlore.dev> <356173.patch.e366fef2f1e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356173#discussion_r1844743118
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/esp-generate/package.nix b/pkgs/by-name/es/esp-generate/package.nix
> @@ -0,0 +1,22 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-hYgEZvRXXhgzuNuSu4ytrlWDwlVYX6R46agu+BxrbEo=";
> +
> +  meta = {
> +    description = "Template generation tool to create no_std applications targeting Espressif's chips";
> +    homepage = "https://github.com/BurntSushi/ripgrep";
> +    license = lib.licenses.mit;

```suggestion
    license = with lib.licenses; [ mit /* or */ asl20 ];
```
Copied from espflash:
https://github.com/NixOS/nixpkgs/blob/dc460ec76cbff0e66e269457d7b728432263166c/pkgs/by-name/es/espflash/package.nix#L59
