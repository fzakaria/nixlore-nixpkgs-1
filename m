From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-converter: init at 0-unstable-2025-04-14
Date: Fri, 02 May 2025 11:34:26 +0000
Message-ID: <403576.rc2071485187@nixpkgs.nixlore.dev>
In-Reply-To: <403576.patch.08b2bab3fd01@nixpkgs.nixlore.dev>
References: <403576@nixpkgs.nixlore.dev> <403576.patch.08b2bab3fd01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403576#discussion_r2071485187
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-converter/package.nix b/pkgs/by-name/ni/nix-converter/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  buildGoModule,
> +  fetchFromGitHub,
> +  nix-update-script,
> +}:
> +
> +buildGoModule {
> +  pname = "nix-converter";
> +  version = "unstable-2025-04-14";

```suggestion
  version = "0-unstable-2025-04-14";
```
