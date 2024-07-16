From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goread: init at 1.6.5
Date: Tue, 16 Jul 2024 20:00:51 +0000
Message-ID: <327694.rc1680001144@nixpkgs.nixlore.dev>
In-Reply-To: <327694.patch.805cdc576a8a@nixpkgs.nixlore.dev>
References: <327694@nixpkgs.nixlore.dev> <327694.patch.805cdc576a8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327694#discussion_r1680001144
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goread/package.nix b/pkgs/by-name/go/goread/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +  vendorHash = "sha256-/kxEnw8l9S7WNMcPh1x7xqiQ3L61DSn6DCIvJlyrip0=";
> +
> +  meta = {
> +    description = "Beautiful program to read your RSS/Atom feeds right in the terminal";
> +    homepage = "https://github.com/TypicalAM/goread";
> +    changelog = "https://github.com/TypicalAM/goread/releases/tag/v${version}";
> +    license = lib.licenses.gpl3Plus;
> +    mainProgram = "goread";

I assume you plan to maintain this?

```suggestion
    mainProgram = "goread";
    maintainers = with lib.maintainers; [ schnow265 ];
```
