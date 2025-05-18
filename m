From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spoolman: init at 0.22.1
Date: Sun, 18 May 2025 10:21:19 +0000
Message-ID: <316110.rc2094469106@nixpkgs.nixlore.dev>
In-Reply-To: <316110.patch.c649478ee981@nixpkgs.nixlore.dev>
References: <316110@nixpkgs.nixlore.dev> <316110.patch.c649478ee981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316110#discussion_r2094469106
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spoolman/common.nix b/pkgs/by-name/sp/spoolman/common.nix
> @@ -0,0 +1,22 @@
> +{ lib, fetchFromGitHub }:
> +let
> +  version = "unstable-2024-05-31";

```suggestion
  version = "0.22.1";
```
