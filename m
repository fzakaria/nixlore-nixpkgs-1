From: "fehnomenal" <fehnomenal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxlint: 0.16.9 -> 1.3.0
Date: Sun, 22 Jun 2025 16:27:29 +0000
Message-ID: <415723.rc2160397157@nixpkgs.nixlore.dev>
In-Reply-To: <415723.patch.9e1241970b79@nixpkgs.nixlore.dev>
References: <415723@nixpkgs.nixlore.dev> <415723.patch.9e1241970b79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415723#discussion_r2160397157
X-GitHub-Login: fehnomenal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ox/oxlint/package.nix b/pkgs/by-name/ox/oxlint/package.nix
> @@ -7,17 +7,17 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "oxlint";
> -  version = "0.18.0";
> +  version = "1.1.0";

```suggestion
  version = "1.2.0";
```
