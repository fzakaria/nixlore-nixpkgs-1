From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] catppuccin-plymouth: unstable-2022-12-10 -> 0-unstable-2024-05-28
Date: Sat, 01 Jun 2024 05:03:10 +0000
Message-ID: <315826.rc1623148132@nixpkgs.nixlore.dev>
In-Reply-To: <315826.rc1622961914@nixpkgs.nixlore.dev>
References: <315826@nixpkgs.nixlore.dev> <315826.rc1622961914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315826#discussion_r1623148132
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catppuccin-plymouth/package.nix b/pkgs/by-name/ca/catppuccin-plymouth/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +      sed -i 's:\(^ImageDir=\)/usr:\1'"$out"':' catppuccin-${variant}.plymouth
> +      mkdir -p $out/share/plymouth/themes/catppuccin-${variant}
> +      cp * $out/share/plymouth/themes/catppuccin-${variant}
> +
> +      runHook postInstall
> +    '';
> +
> +    passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };

Done. Thanks.
