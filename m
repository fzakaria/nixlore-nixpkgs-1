From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ac-library: 1.5.1 -> 1.6
Date: Sat, 24 May 2025 01:40:00 +0000
Message-ID: <403590.rc2105659309@nixpkgs.nixlore.dev>
In-Reply-To: <403590.patch.d944d582c020@nixpkgs.nixlore.dev>
References: <403590@nixpkgs.nixlore.dev> <403590.patch.d944d582c020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403590#discussion_r2105659309
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/ac-library/package.nix b/pkgs/by-name/ac/ac-library/package.nix
> @@ -26,6 +28,41 @@ stdenv.mkDerivation (finalAttrs: {
>      python3
>    ];
>  
> +  nativeBuildInputs = [

```suggestion
  nativeInstallCheckInputs = [
```
if it works
