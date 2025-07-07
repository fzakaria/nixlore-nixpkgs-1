From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: 13.0.10 -> 14.0.5
Date: Mon, 07 Jul 2025 00:41:29 +0000
Message-ID: <421369.rc2188762708@nixpkgs.nixlore.dev>
In-Reply-To: <421369.rc2187012465@nixpkgs.nixlore.dev>
References: <421369@nixpkgs.nixlore.dev> <421369.rc2187012465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421369#discussion_r2188762708
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/super-productivity/package.nix b/pkgs/by-name/su/super-productivity/package.nix
> @@ -7,25 +7,65 @@
> [...]
> +      # This means only the root lockfile is checked for consistancy,
> +      # but that should not be an issue.
> +      cp package-lock.json $out
> +    '';
> +
> +    dontInstall = true;
> +
> +    outputHash = "sha256-hA4MqRbdgpZ1REH3Ui3dGBSidgeM3yMb+ko5Rve0rBg=";

I updated the commit to use `normalizeHash`.
Let me know if I am misusing it.
