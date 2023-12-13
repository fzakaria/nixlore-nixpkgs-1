From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoxide: 0.9.2 -> unstable-2023-11-20
Date: Wed, 13 Dec 2023 03:41:34 +0000
Message-ID: <273882.rc1424812450@nixpkgs.nixlore.dev>
In-Reply-To: <273882.patch.7d1cb7dbaaa2@nixpkgs.nixlore.dev>
References: <273882@nixpkgs.nixlore.dev> <273882.patch.7d1cb7dbaaa2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273882#discussion_r1424812450
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zoxide/default.nix b/pkgs/tools/misc/zoxide/default.nix
> @@ -10,13 +10,13 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "zoxide";
> -  version = "0.9.2";
> +  version = "unstable-20-11-2023";

```suggestion
  version = "unstable-2023-11-20";
```

(Same with the commit message and PR title, please)
