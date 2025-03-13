From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] litemdview: unbreak on GCC 14
Date: Thu, 13 Mar 2025 08:53:17 +0000
Message-ID: <388843.rc1993050463@nixpkgs.nixlore.dev>
In-Reply-To: <388843.patch.49fd5ff33d54@nixpkgs.nixlore.dev>
References: <388843@nixpkgs.nixlore.dev> <388843.patch.49fd5ff33d54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388843#discussion_r1993050463
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/litemdview/package.nix b/pkgs/by-name/li/litemdview/package.nix
> @@ -29,7 +29,17 @@ stdenv.mkDerivation rec {
> [...]
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  doInstallCheck = true;
> +
> +  meta = {
>      homepage = "https://notabug.org/g0tsu/litemdview";

```suggestion
    homepage = "https://codeberg.org/g0tsu/litemdview";
```
To reflect the `src` change
