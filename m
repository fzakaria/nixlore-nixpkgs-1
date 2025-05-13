From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cudaPackages: introduce and use cudaLib
Date: Tue, 13 May 2025 21:45:23 +0000
Message-ID: <406531.rc2087680236@nixpkgs.nixlore.dev>
In-Reply-To: <406531.patch.688e14d21a38@nixpkgs.nixlore.dev>
References: <406531@nixpkgs.nixlore.dev> <406531.patch.688e14d21a38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406531#discussion_r2087680236
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/cusparselt/extension.nix b/pkgs/development/cuda-modules/cusparselt/extension.nix
> @@ -54,17 +50,12 @@ let
> [...]
> -  redistArch = flags.getRedistArch hostPlatform.system;
>    # platformIsSupported :: Manifests -> Boolean
>    platformIsSupported =
>      { feature, redistrib, ... }:
>      (attrsets.attrByPath [
>        pname
> -      redistArch
> +      redistSystem

I was also wondering what else to call this, I felt like going more offensive and calling this something like `systemNvidia`
