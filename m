From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] justbuild: 1.3.1 -> 1.3.2 + improvements
Date: Sun, 13 Oct 2024 23:15:57 +0000
Message-ID: <348256.rc1798617963@nixpkgs.nixlore.dev>
In-Reply-To: <348256.rc1798617311@nixpkgs.nixlore.dev>
References: <348256@nixpkgs.nixlore.dev> <348256.rc1798617311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348256#discussion_r1798617963
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/justbuild/package.nix b/pkgs/by-name/ju/justbuild/package.nix
> @@ -165,11 +171,22 @@ stdenv.mkDerivation rec {
> [...]
> +
> +  meta = {
>      broken = stdenv.hostPlatform.isDarwin;
>      description = "Generic build tool";
>      homepage = "https://github.com/just-buildsystem/justbuild";
> -    license = licenses.asl20;
> -    maintainers = with maintainers; [clkamp];
> +    changelog = "https://github.com/just-buildsystem/justbuild/releases/tag/v1.3.2";

oopsie. Fixed.
