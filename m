From: "wackbyte" <wackbyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lune: 0.7.11 -> 0.8.0
Date: Wed, 24 Jan 2024 13:39:03 +0000
Message-ID: <281019.rc1464927355@nixpkgs.nixlore.dev>
In-Reply-To: <281019.rc1464915549@nixpkgs.nixlore.dev>
References: <281019@nixpkgs.nixlore.dev> <281019.rc1464915549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281019#discussion_r1464927355
X-GitHub-Login: wackbyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lune/default.nix b/pkgs/development/interpreters/lune/default.nix
> @@ -40,14 +49,14 @@ rustPlatform.buildRustPackage rec {
> [...]
>    meta = with lib; {
>      description = "A standalone Luau script runtime";
> -    homepage = "https://github.com/filiptibell/lune";
> -    changelog = "https://github.com/filiptibell/lune/blob/${src.rev}/CHANGELOG.md";
> +    homepage = "https://github.com/lune-org/lune";
> +    changelog = "https://github.com/lune-org/lune/blob/${src.rev}/CHANGELOG.md";
>      license = licenses.mpl20;
>      maintainers = with maintainers; [ lammermann ];

cc @lammermann
