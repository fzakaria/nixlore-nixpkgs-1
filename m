From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vcpkg: support builtin-baseline without git
Date: Tue, 13 Aug 2024 22:41:21 +0000
Message-ID: <329939.rc1716037248@nixpkgs.nixlore.dev>
In-Reply-To: <329939.patch.9443df541aa7@nixpkgs.nixlore.dev>
References: <329939@nixpkgs.nixlore.dev> <329939.patch.9443df541aa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329939#discussion_r1716037248
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vc/vcpkg/package.nix b/pkgs/by-name/vc/vcpkg/package.nix
> @@ -65,7 +65,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      '';
>  
>    meta = {
> -    description = "C++ Library Manager";
> +    description = "C++ Library Manager for Windows, Linux, and MacOS";

The official capitalization is “macOS” ([source](https://apple.com/macos)).

```suggestion
    description = "C++ Library Manager for Windows, Linux, and macOS";
```
