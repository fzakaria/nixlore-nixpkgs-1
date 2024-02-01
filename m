From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci-edit: init at 51-unstable-2023-04-11
Date: Thu, 01 Feb 2024 19:02:11 +0000
Message-ID: <279127.rc1474982645@nixpkgs.nixlore.dev>
In-Reply-To: <279127.patch.c44196447fec@nixpkgs.nixlore.dev>
References: <279127@nixpkgs.nixlore.dev> <279127.patch.c44196447fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279127#discussion_r1474982645
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/ci-edit/package.nix b/pkgs/by-name/ci/ci-edit/package.nix
> @@ -0,0 +1,38 @@
> +{ lib
> +, python3
> +, fetchFromGitHub
> +}:
> +
> +python3.pkgs.buildPythonApplication {
> +  pname = "ci-edit";
> +  version = "unstable-2023-04-11";

If the official release (although not tagged) was v51, maybe we could make the version reflect that? https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming

```suggestion
  version = "v51-unstable-2023-04-11";
```
