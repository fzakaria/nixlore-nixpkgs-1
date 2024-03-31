From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pvsneslib: init at 4.2.0
Date: Sun, 31 Mar 2024 21:09:23 +0000
Message-ID: <300270.rc1545802665@nixpkgs.nixlore.dev>
In-Reply-To: <300270.rc1545463952@nixpkgs.nixlore.dev>
References: <300270@nixpkgs.nixlore.dev> <300270.rc1545463952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300270#discussion_r1545802665
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pvsneslib/default.nix b/pkgs/development/libraries/pvsneslib/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  };
> +
> +  patches = [ ./fixed_makefiles.patch ];
> +
> +  nativeBuildInputs = [ gnumake cmake gcc ];
> +
> +  configurePhase = ''
> +    echo "No configurePhase"

Then you should try `dontUseCmakeConfigure = true;`
