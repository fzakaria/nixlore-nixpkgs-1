From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stormlib: 9.22 -> 9.23
Date: Sun, 21 Apr 2024 01:20:56 +0000
Message-ID: <305444.rc1573480267@nixpkgs.nixlore.dev>
In-Reply-To: <305444.rc1573139297@nixpkgs.nixlore.dev>
References: <305444@nixpkgs.nixlore.dev> <305444.rc1573139297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305444#discussion_r1573480267
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stormlib/package.nix b/pkgs/by-name/st/stormlib/package.nix
> @@ -1,41 +1,60 @@
> [...]
> +      --replace "FRAMEWORK DESTINATION /Library/Frameworks" "FRAMEWORK DESTINATION Library/Frameworks"
> +  '';
> +
> +  meta = {
>      homepage = "https://github.com/ladislav-zezula/StormLib";
> -    license = licenses.mit;
>      description = "An open-source project that can work with Blizzard MPQ archives";
> -    mainProgram = "storm_test";

Yes. When I built it, there was no bin/ subdir.
