From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protege: init at 5.6.4
Date: Mon, 03 Jun 2024 13:55:45 +0000
Message-ID: <316647.rc1624506653@nixpkgs.nixlore.dev>
In-Reply-To: <316647.rc1623412306@nixpkgs.nixlore.dev>
References: <316647@nixpkgs.nixlore.dev> <316647.rc1623412306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316647#discussion_r1624506653
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protege/package.nix b/pkgs/by-name/pr/protege/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +      runHook postInstall
> +    '';
> +  };
> +in
> +stdenvNoCC.mkDerivation rec {
> +  inherit pname version;
> +
> +  buildInputs = [ protege-build ];

`nix-store --optimise`
