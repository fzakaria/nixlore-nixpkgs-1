From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepcool-digital-linux: init package and module
Date: Sun, 22 Jun 2025 02:42:14 +0000
Message-ID: <418236.rc2160204887@nixpkgs.nixlore.dev>
In-Reply-To: <418236.patch.9f9d9144e01d@nixpkgs.nixlore.dev>
References: <418236@nixpkgs.nixlore.dev> <418236.patch.9f9d9144e01d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418236#discussion_r2160204887
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deepcool-digital-linux/package.nix b/pkgs/by-name/de/deepcool-digital-linux/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  meta = {
> +    description = "Linux version for the DeepCool Digital Windows software";
> +    homepage = "https://github.com/Nortank12/deepcool-digital-linux";

```suggestion
    homepage = "https://github.com/Nortank12/deepcool-digital-linux";
    changelog = "https://github.com/Nortank12/deepcool-digital-linux/releases/tag/v${finalAttrs.version}";
```
