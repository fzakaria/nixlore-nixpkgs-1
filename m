From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/55] inter-nerdfont: init at 4.0
Date: Thu, 11 Jul 2024 15:38:34 +0000
Message-ID: <326331.rc1674245282@nixpkgs.nixlore.dev>
In-Reply-To: <326331.rc1674220723@nixpkgs.nixlore.dev>
References: <326331@nixpkgs.nixlore.dev> <326331.rc1674220723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326331#discussion_r1674245282
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inter-nerdfont/package.nix b/pkgs/by-name/in/inter-nerdfont/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  buildInputs = builtins.attrValues {
> +    inherit (pkgs)
> +      fontforge
> +      nerd-font-patcher;
> +  };

you'd have to change the package expression's argset as well
