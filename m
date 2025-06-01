From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itamae: update all gems to latest versions
Date: Sun, 01 Jun 2025 17:06:28 +0000
Message-ID: <411165.rc2119348286@nixpkgs.nixlore.dev>
In-Reply-To: <411165@nixpkgs.nixlore.dev>
References: <411165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411165#discussion_r2119348286
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/it/itamae/package.nix b/pkgs/by-name/it/itamae/package.nix
> @@ -4,19 +4,19 @@
> [...]
>    meta = with lib; {
>      description = "Simple and lightweight configuration management tool inspired by Chef";
>      homepage = "https://itamae.kitchen/";
>      license = with licenses; mit;
>      maintainers = with maintainers; [ refi64 ];
>      platforms = platforms.unix;
> -    mainProgram = "itamae";
> +    mainProgram = pname;

This pattern is discouraged #277994
