From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gancio: init at 1.19.0
Date: Fri, 12 Jan 2024 21:40:27 +0000
Message-ID: <279011.rc1450949534@nixpkgs.nixlore.dev>
In-Reply-To: <279011.r1819094236@nixpkgs.nixlore.dev>
References: <279011@nixpkgs.nixlore.dev> <279011.r1819094236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279011#discussion_r1450949534
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/gancio/default.nix b/pkgs/servers/web-apps/gancio/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +    buildInputs = [ vips ];
> +    postInstall = ''
> +      yarn --offline run install
> +    '';
> +  };
> +
> +  # build need a writeable node_modules
> +  configurePhase = ''

runHooks
