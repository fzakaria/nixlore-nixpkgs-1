From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] azure-artifacts-credprovider: init at 1.0.9
Date: Thu, 24 Oct 2024 07:35:58 +0000
Message-ID: <275285.rc1814430719@nixpkgs.nixlore.dev>
In-Reply-To: <275285.patch.27ecc78052d3@nixpkgs.nixlore.dev>
References: <275285@nixpkgs.nixlore.dev> <275285.patch.27ecc78052d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275285#discussion_r1814430719
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azure-artifacts-credprovider/package.nix b/pkgs/by-name/az/azure-artifacts-credprovider/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +, zlib
> +, curl
> +, dotnet-sdk_6
> +, fetchFromGitHub
> +}:
> +buildDotnetModule rec {
> +  inherit dotnet-sdk_6;
> +  version = "1.0.9";

```suggestion
  version = "1.3.0";
```
New version released by now
