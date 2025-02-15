From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koto-ls: init at 0.15.0
Date: Sat, 15 Feb 2025 23:38:33 +0000
Message-ID: <382317.rc1957209714@nixpkgs.nixlore.dev>
In-Reply-To: <382317.patch.594efeee2c07@nixpkgs.nixlore.dev>
References: <382317@nixpkgs.nixlore.dev> <382317.patch.594efeee2c07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382317#discussion_r1957209714
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koto-ls/package.nix b/pkgs/by-name/ko/koto-ls/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-sDgLvZcLW2lC0fCMOdSX2OvaqOG1GMfQiwAPit6L2/g=";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Language server for Koto";
> +    homepage = "https://github.com/koto-lang/koto-ls";

```suggestion
    homepage = "https://github.com/koto-lang/koto-ls";
    changelog = "https://github.com/koto-lang/koto-ls/releases/tag/v${version}/CHANGELOG.md"
```
