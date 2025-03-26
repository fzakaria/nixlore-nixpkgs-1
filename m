From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] warehouse: init at 2.0.2
Date: Wed, 26 Mar 2025 15:22:47 +0000
Message-ID: <393407.rc2014423456@nixpkgs.nixlore.dev>
In-Reply-To: <393407.patch.b474165b61a8@nixpkgs.nixlore.dev>
References: <393407@nixpkgs.nixlore.dev> <393407.patch.b474165b61a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393407#discussion_r2014423456
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flatpak-xdg-utils/package.nix b/pkgs/by-name/fl/flatpak-xdg-utils/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "flatpak-xdg-utils";
> +  version = "1.0.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "flatpak";
> +    repo = "flatpak-xdg-utils";
> +    rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
