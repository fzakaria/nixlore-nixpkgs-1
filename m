From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] argc: 1.14.0 -> 1.17.0
Date: Sun, 21 Apr 2024 13:05:50 +0000
Message-ID: <292869.rc1573746888@nixpkgs.nixlore.dev>
In-Reply-To: <292869.patch.1bbaa82fbe89@nixpkgs.nixlore.dev>
References: <292869@nixpkgs.nixlore.dev> <292869.patch.1bbaa82fbe89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292869#discussion_r1573746888
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/argc/default.nix b/pkgs/development/tools/argc/default.nix
> @@ -1,21 +1,22 @@
> [...]
> +  fetchFromGitHub,
> +  installShellFiles,
>  }:
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "argc";
> -  version = "1.14.0";
> +  version = "1.15.0";

```suggestion
  version = "1.17.0";
```
