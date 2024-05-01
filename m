From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.reditorsupport.r: init 2.8.2
Date: Wed, 01 May 2024 17:27:04 +0000
Message-ID: <308311.rc1586539772@nixpkgs.nixlore.dev>
In-Reply-To: <308311.patch.b40da1f02add@nixpkgs.nixlore.dev>
References: <308311@nixpkgs.nixlore.dev> <308311.patch.b40da1f02add@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308311#discussion_r1586539772
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/reditorsupport.r/default.nix b/pkgs/applications/editors/vscode/extensions/reditorsupport.r/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +}:
> +
> +vscode-utils.buildVscodeMarketplaceExtension {
> +  mktplcRef = {
> +    name = "r";
> +    publisher = "reditorsupport";
> +    version = "2.8.2";
> +    sha256 = "sha256-FPL/JjW452KRchcQ0iHXRJarZXvS3B8PvZhXjf3rMhQ=";

```suggestion
    hash = "sha256-FPL/JjW452KRchcQ0iHXRJarZXvS3B8PvZhXjf3rMhQ=";
```
