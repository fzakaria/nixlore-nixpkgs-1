From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5-rose-pine: init at 0-unstable-2024-03-01
Date: Fri, 01 Mar 2024 04:33:52 +0000
Message-ID: <292491.rc1508468708@nixpkgs.nixlore.dev>
In-Reply-To: <292491.patch.cce7bb25e112@nixpkgs.nixlore.dev>
References: <292491@nixpkgs.nixlore.dev> <292491.patch.cce7bb25e112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292491#discussion_r1508468708
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-rose-pine/package.nix b/pkgs/by-name/fc/fcitx5-rose-pine/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +
> +  meta = {
> +    description = "Fcitx5 themes based on Rosé Pine";
> +    homepage = "https://github.com/rose-pine/fcitx5";

`meta.license` should be set, but I don't find a proper license under the upstream repo. In such cases it should be set to `lib.licenses.unfree`; see https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes
