From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxcd-operator-mcp: init at 0.20.0
Date: Wed, 14 May 2025 12:54:30 +0000
Message-ID: <406488.rc2088877157@nixpkgs.nixlore.dev>
In-Reply-To: <406488.patch.83fccab40aec@nixpkgs.nixlore.dev>
References: <406488@nixpkgs.nixlore.dev> <406488.patch.83fccab40aec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406488#discussion_r2088877157
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluxcd-operator-mcp/package.nix b/pkgs/by-name/fl/fluxcd-operator-mcp/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  buildGo124Module,
> +  fetchFromGitHub,
> +  installShellFiles,
> +  versionCheckHook,
> +  nix-update-script,
> +  stdenv,
> +}:
> +buildGo124Module (finalAttrs: {

```suggestion
buildGoModule (finalAttrs: {
```
