From: "repomaa" <repomaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ksoloti: init at 1.0.12-8
Date: Fri, 14 Jun 2024 08:39:13 +0000
Message-ID: <319591.rc1639484539@nixpkgs.nixlore.dev>
In-Reply-To: <319591.rc1638713391@nixpkgs.nixlore.dev>
References: <319591@nixpkgs.nixlore.dev> <319591.rc1638713391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319591#discussion_r1639484539
X-GitHub-Login: repomaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ks/ksoloti/package.nix b/pkgs/by-name/ks/ksoloti/package.nix
> @@ -0,0 +1,181 @@
> [...]
> +    '';
> +  };
> +
> +  ksoloti-runtime = stdenv.mkDerivation {
> +    name = "ksoloti-runtime";
> +    inherit src;
> +    buildInputs = [ chibios ];
> +    nativeBuildInputs = [ patched-dfu-util gcc-arm-embedded-6 ];

yes it's strictly the firmware for the ksoloti core or axoloti core.
