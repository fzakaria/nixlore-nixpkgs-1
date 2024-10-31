From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] certdump: unstable-2023-07-12 -> 0-unstable-2023-12-25
Date: Thu, 31 Oct 2024 06:24:10 +0000
Message-ID: <352540.rc1823820552@nixpkgs.nixlore.dev>
In-Reply-To: <352540.patch.774b5ead0b87@nixpkgs.nixlore.dev>
References: <352540@nixpkgs.nixlore.dev> <352540.patch.774b5ead0b87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352540#discussion_r1823820552
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/certdump/package.nix b/pkgs/by-name/ce/certdump/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  buildDotnetModule,
> +  fetchFromGitHub,
> +  stdenv,
> +}:
> +
> +buildDotnetModule rec {
> +  pname = "certdump";
> +  version = "unstable-2023-12-25";

```suggestion
  version = "0-unstable-2023-12-25";
```

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning
