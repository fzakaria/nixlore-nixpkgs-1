From: "KDanisme" <KDanisme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yamlfmt: 0.12.0 -> 0.12.1
Date: Tue, 07 May 2024 15:17:30 +0000
Message-ID: <309773.rc1592669566@nixpkgs.nixlore.dev>
In-Reply-To: <309773.rc1592171302@nixpkgs.nixlore.dev>
References: <309773@nixpkgs.nixlore.dev> <309773.rc1592171302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309773#discussion_r1592669566
X-GitHub-Login: KDanisme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yamlfmt/default.nix b/pkgs/development/tools/yamlfmt/default.nix
> @@ -2,13 +2,13 @@
> [...]
>      owner = "google";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-hT5+7WaFl19iIdXWFPD82BE9z/2wzHKJJvVE4ZpZwsk=";
> +    sha256 = "sha256-VAXDkD4JLoiTomCNtuex/ZEAZtWDEEg5cxETYemvQW8=";
>    };
>  
>    vendorHash = "sha256-UfULQw7wAEJjTFp6+ACF5Ki04eFKeUEgmbt1c8pUolA=";

VendorHash has hasn't chaned, this patch is only one commit https://github.com/google/yamlfmt/commit/9311c4081aae8b11bec5343ad6fe9932c1c6967d
Version 0.12.0 is broken right now, formatting anything from stdin outputs a byte array
