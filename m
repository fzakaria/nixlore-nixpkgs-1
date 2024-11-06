From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.gjs-osk: init at unstable-2024-09-24
Date: Wed, 06 Nov 2024 08:51:31 +0000
Message-ID: <353698.rc1830609982@nixpkgs.nixlore.dev>
In-Reply-To: <353698.patch.9336871f52f7@nixpkgs.nixlore.dev>
References: <353698@nixpkgs.nixlore.dev> <353698.patch.9336871f52f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353698#discussion_r1830609982
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/gjs-osk/default.nix b/pkgs/desktops/gnome/extensions/gjs-osk/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    repo = pname;
> +    rev = "2506a863b277339805519bca06d1b101cf92eb32";
> +    sha256 = "sha256-AogDo0A50SLY2YiMdtXTG/j1m3Zgu9CMTxJjNyWu4bE=";
> +  };
> +
> +  nativeBuildInputs = [ jq ];
> +
> +  passthru = {

We typically place `passthru` in the bottom, see https://github.com/jtojnar/nixpkgs-hammering/blob/922ec48e954235772735191acc9f2cefeb7b6604/explanations/attribute-ordering.md.
