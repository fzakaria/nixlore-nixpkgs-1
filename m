From: "Rucadi" <Rucadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smtp4dev: init at 3.3.4
Date: Sat, 06 Apr 2024 12:03:24 +0000
Message-ID: <301010.rc1554576516@nixpkgs.nixlore.dev>
In-Reply-To: <301010.rc1554559387@nixpkgs.nixlore.dev>
References: <301010@nixpkgs.nixlore.dev> <301010.rc1554559387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301010#discussion_r1554576516
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smtp4dev/package.nix b/pkgs/by-name/sm/smtp4dev/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +      cp  -R ../wwwroot $out/wwwroot
> +    '';
> +  };
> +in
> +buildDotnetModule rec {
> +  pname = "smtp4dev";
> +  src = gsrc;
> +  inherit version;

Wow I'm dumb! Thanks ❤️
