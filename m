From: "ShaddyDC" <ShaddyDC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] f3d: Add openusd plugin
Date: Fri, 16 May 2025 11:39:02 +0000
Message-ID: <407347.rc2092883321@nixpkgs.nixlore.dev>
In-Reply-To: <407347.rc2092824576@nixpkgs.nixlore.dev>
References: <407347@nixpkgs.nixlore.dev> <407347.rc2092824576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407347#discussion_r2092883321
X-GitHub-Login: ShaddyDC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/f3/f3d/package.nix b/pkgs/by-name/f3/f3d/package.nix
> @@ -17,6 +20,7 @@
>    fontconfig,
>    withManual ? !stdenv.hostPlatform.isDarwin,
>    withPythonBinding ? false,
> +  withUsd ? true,

oh wow, that's quite clever! is applied
