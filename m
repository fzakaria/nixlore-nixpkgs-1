From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kalgebra: init at 23.08.3
Date: Mon, 04 Dec 2023 05:51:04 +0000
Message-ID: <271424.rc1413398581@nixpkgs.nixlore.dev>
In-Reply-To: <271424.patch.44d6d9ff6a2d@nixpkgs.nixlore.dev>
References: <271424@nixpkgs.nixlore.dev> <271424.patch.44d6d9ff6a2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271424#discussion_r1413398581
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kalgebra.nix b/pkgs/applications/kde/kalgebra.nix
> @@ -0,0 +1,20 @@
> [...]
> +  pname = "kalgebra";
> +  outputs = [ "out" "dev" ];
> +  meta = {
> +    homepage = "https://apps.kde.org/kalgebra/";
> +    description = "Graphing calculator";
> +    license = with lib.licenses; [ gpl2 ];
> +    maintainers = with lib.maintainers; [ ninjafb ];
> +  };

Please keep the `meta` attribute at the end, just like most of the derivations in `nixpkgs`.
