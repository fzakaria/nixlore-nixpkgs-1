From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomnatong: init at 5.07
Date: Fri, 08 Dec 2023 09:21:13 +0000
Message-ID: <269224.rc1420161238@nixpkgs.nixlore.dev>
In-Reply-To: <269224.patch.08d0d50a4abd@nixpkgs.nixlore.dev>
References: <269224@nixpkgs.nixlore.dev> <269224.patch.08d0d50a4abd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269224#discussion_r1420161238
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nomnatong/package.nix b/pkgs/by-name/no/nomnatong/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    python3Packages.afdko
> +    python3Packages.fonttools
> +  ];
> +
> +  sourceRoot = "source/src";

```suggestion
  sourceRoot = "${src.name}/src";
```
