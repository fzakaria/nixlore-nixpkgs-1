From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cnsprcy : 0.2.0 -> 0.3.2
Date: Wed, 02 Apr 2025 08:37:36 +0000
Message-ID: <395109.rc2024349614@nixpkgs.nixlore.dev>
In-Reply-To: <395109.patch.2d41bd05c2b7@nixpkgs.nixlore.dev>
References: <395109@nixpkgs.nixlore.dev> <395109.patch.2d41bd05c2b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395109#discussion_r2024349614
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cn/cnsprcy/package.nix b/pkgs/by-name/cn/cnsprcy/package.nix
> @@ -5,19 +5,29 @@
>    sqlite,
>  }:
>  
> -rustPlatform.buildRustPackage {
> +rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "cnsprcy";
> -  version = "0.2.0";
> +  version = "0.3.0";

We also need to rename the commit and PR title and regenerate the hashes

```suggestion
  version = "0.3.1";
```

Note that the title should be:

```
cnsprcy : 0.2.0 -> 0.3.1
```

So only the changes between the `version` attribute, and without the `v`.
