From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blheli-cohfigurator: init at 1.2.0
Date: Sun, 12 May 2024 20:46:51 +0000
Message-ID: <310820.rc1597711335@nixpkgs.nixlore.dev>
In-Reply-To: <310820.patch.11f6bc1128c3@nixpkgs.nixlore.dev>
References: <310820@nixpkgs.nixlore.dev> <310820.patch.11f6bc1128c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310820#discussion_r1597711335
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blheli-configurator/package.nix b/pkgs/by-name/bl/blheli-configurator/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "An application for flashing and configuration of BLHeli firmware";
> +    mainProgram = "blheli-configurator";
> +    longDescription = ''
> +      An application for BLHeli firmware flashing and configuration.
> +    '';

`longDescription` is shorter than `description`. Maybe drop it.
