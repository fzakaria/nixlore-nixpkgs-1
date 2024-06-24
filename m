From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] protoc-gen-tonic: 0.3.0 -> 0.4.0, protoc-gen-prost: 0.2.3 -> 0.3.1, protoc-gen-prost-serde: 0.2.3 -> 0.3.0, protoc-gen-prost-crate: 0.3.1 -> 0.4.0
Date: Mon, 24 Jun 2024 12:05:12 +0000
Message-ID: <321761.rc1650917830@nixpkgs.nixlore.dev>
In-Reply-To: <321761.patch.c86d8aa179da@nixpkgs.nixlore.dev>
References: <321761@nixpkgs.nixlore.dev> <321761.patch.c86d8aa179da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321761#discussion_r1650917830
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protoc-gen-prost-serde/package.nix b/pkgs/by-name/pr/protoc-gen-prost-serde/package.nix
> @@ -1,26 +1,32 @@
> [...]
>    pname = "protoc-gen-prost-serde";
> -  version = "0.2.3";
> +  version = "0.3.0";
>  
>    src = fetchCrate {
>      inherit pname version;
> -    sha256 = "sha256-V2Z6m9y/bBwrr1mgKXKZjVg+LqTe+GalN/AeaICyE64=";
> +    sha256 = "sha256-O2Mpft31ZQncqETWzwD73I1nX1Wt5XVHcTJUk5qhRLY=";

```suggestion
    hash = "sha256-O2Mpft31ZQncqETWzwD73I1nX1Wt5XVHcTJUk5qhRLY=";
```
