From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aegisub: 3.3.3 -> 11
Date: Tue, 03 Sep 2024 20:22:28 +0000
Message-ID: <337875.rc1742641328@nixpkgs.nixlore.dev>
In-Reply-To: <337875.patch.83a5df546b33@nixpkgs.nixlore.dev>
References: <337875@nixpkgs.nixlore.dev> <337875.patch.83a5df546b33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337875#discussion_r1742641328
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aegisub/package.nix b/pkgs/by-name/ae/aegisub/package.nix
> @@ -1,158 +1,295 @@
> [...]
> +    packageOverrides =
> +      ps: with ps; [
> +        luafilesystem
> +        moonscript
> +      ];
> +  };
> +
> +  # from subprojects folder

Do we really cannot use the system libraries?
