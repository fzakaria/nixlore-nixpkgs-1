From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xwayland-run: init at 0.0.2
Date: Fri, 15 Dec 2023 17:14:58 +0000
Message-ID: <273453.rc1428228313@nixpkgs.nixlore.dev>
In-Reply-To: <273453.rc1427462087@nixpkgs.nixlore.dev>
References: <273453@nixpkgs.nixlore.dev> <273453.rc1427462087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273453#discussion_r1428228313
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xw/xwayland-run/package.nix b/pkgs/by-name/xw/xwayland-run/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +, ninja
> +, python3
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "xwayland-run";
> +  version = "0.0.2";
> +

it is now in the man output which you might need to explicitly choose to build.
