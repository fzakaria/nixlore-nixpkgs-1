From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gowebly: init at 3.0.2
Date: Sun, 04 May 2025 11:31:47 +0000
Message-ID: <386425.rc2072592138@nixpkgs.nixlore.dev>
In-Reply-To: <386425.patch.c54d973e48f2@nixpkgs.nixlore.dev>
References: <386425@nixpkgs.nixlore.dev> <386425.patch.c54d973e48f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386425#discussion_r2072592138
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gowebly/package.nix b/pkgs/by-name/go/gowebly/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  buildGoModule,
> +  fetchFromGitHub,
> +  go_1_24,
> +  versionCheckHook,
> +  nix-update-script,
> +}:
> +
> +buildGoModule.override { go = go_1_24; } rec {

```suggestion
buildGo124Module rec {
```
