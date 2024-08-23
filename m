From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] dotnet: infrastructure improvements
Date: Fri, 23 Aug 2024 18:56:08 +0000
Message-ID: <336824.rc1729397084@nixpkgs.nixlore.dev>
In-Reply-To: <336824.patch.e33bdf892195@nixpkgs.nixlore.dev>
References: <336824@nixpkgs.nixlore.dev> <336824.patch.e33bdf892195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336824#discussion_r1729397084
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/avalonia/package.nix b/pkgs/by-name/av/avalonia/package.nix
> @@ -0,0 +1,175 @@
> [...]
> +      makeEmptyNupkgInPackages = true;
> +
> +      buildInputs = [
> +        (
> +          with dotnetCorePackages;
> +          combinePackages [
> +            sdk_6_0
> +            sdk_7_0_1xx

Should we really add a new dependency on .NEY 7 when it's EOL?
