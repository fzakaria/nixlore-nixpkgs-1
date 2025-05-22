From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] matrix-conduit: 0.9.0 -> 0.10.3
Date: Thu, 22 May 2025 17:40:36 +0000
Message-ID: <409425.rc2103093098@nixpkgs.nixlore.dev>
In-Reply-To: <409425.patch.f94efea47855@nixpkgs.nixlore.dev>
References: <409425@nixpkgs.nixlore.dev> <409425.patch.f94efea47855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409425#discussion_r2103093098
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rocksdb/package.nix b/pkgs/by-name/ro/rocksdb/package.nix
> @@ -20,13 +20,13 @@
> [...]
>    pname = "rocksdb";
> -  version = "9.10.0";
> +  version = "10.2.1";
>  
>    src = fetchFromGitHub {
>      owner = "facebook";
>      repo = "rocksdb";
>      rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
