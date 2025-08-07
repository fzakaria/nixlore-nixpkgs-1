From: "louis-thevenet" <louis-thevenet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: 0.11.9 -> 0.13.2
Date: Thu, 07 Aug 2025 17:27:47 +0000
Message-ID: <423662.rc2260979365@nixpkgs.nixlore.dev>
In-Reply-To: <423662.patch.b9b371c2e1f6@nixpkgs.nixlore.dev>
References: <423662@nixpkgs.nixlore.dev> <423662.patch.b9b371c2e1f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423662#discussion_r2260979365
X-GitHub-Login: louis-thevenet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/television/package.nix b/pkgs/by-name/te/television/package.nix
> @@ -2,22 +2,33 @@
>    lib,
>    rustPlatform,
>    fetchFromGitHub,
> +  makeWrapper,
> +  fd,
>    testers,
>    television,
>    nix-update-script,

```suggestion
  nix-update-script,
  
  extraPackages ? [ ],
```
