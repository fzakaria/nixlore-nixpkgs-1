From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mozhi: init at 0-unstable-2025-04-14
Date: Sat, 24 May 2025 11:37:35 +0000
Message-ID: <410031.rc2105792901@nixpkgs.nixlore.dev>
In-Reply-To: <410031.patch.2844748c4bdf@nixpkgs.nixlore.dev>
References: <410031@nixpkgs.nixlore.dev> <410031.patch.2844748c4bdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410031#discussion_r2105792901
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mozhi/package.nix b/pkgs/by-name/mo/mozhi/package.nix
> @@ -0,0 +1,30 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitea,
> +  unstableGitUpdater,
> +}:
> +buildGoModule (finalAttrs: {

```suggestion
buildGoModule {
```

Unused
