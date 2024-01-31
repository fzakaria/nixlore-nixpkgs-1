From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] celeste64: add package
Date: Wed, 31 Jan 2024 09:18:12 +0000
Message-ID: <285232.rc1472523018@nixpkgs.nixlore.dev>
In-Reply-To: <285232.patch.8c7473767839@nixpkgs.nixlore.dev>
References: <285232@nixpkgs.nixlore.dev> <285232.patch.8c7473767839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285232#discussion_r1472523018
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/celeste64/package.nix b/pkgs/by-name/ce/celeste64/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  libselinux,
> +  libX11,
> +  withSELinux ? false,
> +  ...
> +}:
> +buildDotnetModule {
> +  pname = "celeste64";
> +  version = "unstable-2024.01.31";

```suggestion
  version = "0-unstable-2024.01.31";
```

Please see https://github.com/NixOS/nixpkgs/pull/285232#discussion_r1472515445 and #280312
