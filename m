From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hof: init at 0.6.9-beta.1
Date: Sat, 18 Nov 2023 10:32:38 +0000
Message-ID: <263683.rc1398185091@nixpkgs.nixlore.dev>
In-Reply-To: <263683.patch.f4131a43fa19@nixpkgs.nixlore.dev>
References: <263683@nixpkgs.nixlore.dev> <263683.patch.f4131a43fa19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263683#discussion_r1398185091
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hof/package.nix b/pkgs/by-name/ho/hof/package.nix
> @@ -0,0 +1,35 @@
> +{ lib
> +, buildGoModule
> +, fetchFromGitHub

```suggestion
, fetchFromGitHub
, installShellFiles
```
needed for shell completions
