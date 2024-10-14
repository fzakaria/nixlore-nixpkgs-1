From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourcegit: init at 2025.1
Date: Mon, 14 Oct 2024 10:59:31 +0000
Message-ID: <303865.rc1799270657@nixpkgs.nixlore.dev>
In-Reply-To: <303865.patch.c4017485fe05@nixpkgs.nixlore.dev>
References: <303865@nixpkgs.nixlore.dev> <303865.patch.c4017485fe05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303865#discussion_r1799270657
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sourcegit/package.nix b/pkgs/by-name/so/sourcegit/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +let
> +  binPath = lib.makeBinPath [
> +    git
> +    xdg-utils
> +  ];
> +in
> +
> +buildDotnetModule rec {

```suggestion

buildDotnetModule rec {
```
