From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] get-google-fonts: init at unstable-2020-06-30
Date: Sat, 02 Dec 2023 13:02:59 +0000
Message-ID: <270265.rc1412797029@nixpkgs.nixlore.dev>
In-Reply-To: <270265.patch.9118b07e4aa2@nixpkgs.nixlore.dev>
References: <270265@nixpkgs.nixlore.dev> <270265.patch.9118b07e4aa2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270265#discussion_r1412797029
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/get-google-fonts/package.nix b/pkgs/by-name/ge/get-google-fonts/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +, buildNpmPackage
> +, fetchFromGitHub
> +, fetchpatch
> +}:
> +
> +buildNpmPackage {
> +  pname = "get-google-fonts";
> +  version = "unstable-2020-06-30";

```suggestion
  version = "1.2.2-unstable-2020-06-30";
```

https://github.com/MrMaxie/get-google-fonts/commit/8275ff84fdc1d376d764b61542b52b63e4981e79
