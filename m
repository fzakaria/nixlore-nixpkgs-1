From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ut1999: init at 469d
Date: Sun, 03 Mar 2024 03:53:08 +0000
Message-ID: <292888.rc1510160535@nixpkgs.nixlore.dev>
In-Reply-To: <292888.patch.91797cc88085@nixpkgs.nixlore.dev>
References: <292888@nixpkgs.nixlore.dev> <292888.patch.91797cc88085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292888#discussion_r1510160535
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/ut1999/package.nix b/pkgs/by-name/ut/ut1999/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +
> +    installPhase = ''
> +      mkdir $out
> +      cp -r app/* $out
> +    '';
> +
> +    dontBuild = true;
> +    dontFixup = true;

Again, this could probably be a `runCommand`.
