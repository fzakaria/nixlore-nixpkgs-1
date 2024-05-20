From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tiddit: init at 3.6.1
Date: Mon, 20 May 2024 06:37:41 +0000
Message-ID: <312995.rc1606316555@nixpkgs.nixlore.dev>
In-Reply-To: <312995.patch.196f141973be@nixpkgs.nixlore.dev>
References: <312995@nixpkgs.nixlore.dev> <312995.patch.196f141973be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312995#discussion_r1606316555
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tiddit/package.nix b/pkgs/by-name/ti/tiddit/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  python3,
> +  fetchFromGitHub,
> +  python3Packages,
> +}:
> +let
> +  fermi2 = stdenv.mkDerivation {
> +    pname = "fermi2";
> +    version = "unstable-20210521";

```suggestion
    version = "0-unstable-2021-05-21";
```

see https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming
