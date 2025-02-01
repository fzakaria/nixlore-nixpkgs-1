From: "l1npengfih" <l1npengfih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] socalabs-papu: init at 1.2.0
Date: Sat, 01 Feb 2025 20:34:07 +0000
Message-ID: <376524.rc1938341190@nixpkgs.nixlore.dev>
In-Reply-To: <376524.rc1938340513@nixpkgs.nixlore.dev>
References: <376524@nixpkgs.nixlore.dev> <376524.rc1938340513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376524#discussion_r1938341190
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/socalabs-papu/package.nix b/pkgs/by-name/so/socalabs-papu/package.nix
> @@ -0,0 +1,171 @@
> [...]
> +  pname = "socalabs-papu";
> +  version = "1.1.0";
> +
> +  src =
> +    (fetchFromGitHub {
> +      owner = "FigBug";
> +      repo = "PAPU";
> +      rev = "e7c42c7d9056f21ec5bbdcb101908969effe9db0";

Nope - no tags in the original repo.
