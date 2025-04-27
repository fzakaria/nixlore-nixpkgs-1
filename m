From: "bmwagner18" <bmwagner18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snander: init at 1.7.8
Date: Sun, 27 Apr 2025 00:29:27 +0000
Message-ID: <401003.rc2061870597@nixpkgs.nixlore.dev>
In-Reply-To: <401003.rc2056401781@nixpkgs.nixlore.dev>
References: <401003@nixpkgs.nixlore.dev> <401003.rc2056401781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401003#discussion_r2061870597
X-GitHub-Login: bmwagner18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snander/package.nix b/pkgs/by-name/sn/snander/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    mkdir -p $out/bin
> +    cp src/snander $out/bin/
> +  '';
> +
> +  meta = with lib; {
> +    description = "Serial Nor/nAND/Eeprom programmeR (based on CH341A)";
> +    homepage = "https://github.com/Droid-MAX/SNANDer";
> +    license = licenses.gpl2;

Thank you for pointing this out. I will have it changed in my commit.
