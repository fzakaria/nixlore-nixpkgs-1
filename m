From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerfile-language-server: 0.11.0 -> 0.14.1
Date: Sat, 12 Jul 2025 16:08:16 +0000
Message-ID: <398208.rc2202789523@nixpkgs.nixlore.dev>
In-Reply-To: <398208.patch.7ca6f17bd12a@nixpkgs.nixlore.dev>
References: <398208@nixpkgs.nixlore.dev> <398208.patch.7ca6f17bd12a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398208#discussion_r2202789523
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dockerfile-language-server/package.nix b/pkgs/by-name/do/dockerfile-language-server/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    npm run prepublishOnly
> +  '';
> +
> +  npmDepsHash = "sha256-CaV8ogzw537tWPNyiDre5BfZ54o3CYqL4H5YWfWVHxM=";
> +
> +  meta = {
> +    changelog = "https://github.com/rcjsuen/dockerfile-language-server/blob/${src.tag}/CHANGELOG.md";
> +    description = "A Language server for Dockerfiles powered by Node.js, TypeScript, and VSCode technologies";

According to https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes:

```suggestion
    description = "Language server for Dockerfiles powered by Node.js, TypeScript, and VSCode technologies";
```
