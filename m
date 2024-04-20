From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catppuccin-sddm: init at 1.0.0
Date: Sat, 20 Apr 2024 18:28:31 +0000
Message-ID: <296682.rc1573365000@nixpkgs.nixlore.dev>
In-Reply-To: <296682.rc1573198734@nixpkgs.nixlore.dev>
References: <296682@nixpkgs.nixlore.dev> <296682.rc1573198734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296682#discussion_r1573365000
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/catppuccin-sddm/default.nix b/pkgs/data/themes/catppuccin-sddm/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-SdpkuonPLgCgajW99AzJaR8uvdCPi4MdIxS5eB+Q9WQ=";
> +  };
> +
> +  dontWrapQtApps = true;
> +
> +  buildInputs = [
> +    just

Thanks, modified it !
