From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] espanso: 2.1.8 -> 2.2-unstable-2024-05-14
Date: Sat, 18 May 2024 23:35:09 +0000
Message-ID: <311724.rc1605912048@nixpkgs.nixlore.dev>
In-Reply-To: <311724.rc1605693861@nixpkgs.nixlore.dev>
References: <311724@nixpkgs.nixlore.dev> <311724.rc1605693861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311724#discussion_r1605912048
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/espanso/default.nix b/pkgs/applications/office/espanso/default.nix
> @@ -108,47 +106,47 @@ rustPlatform.buildRustPackage rec {
> [...]
>    meta = with lib; {
>      description = "Cross-platform Text Expander written in Rust";
>      mainProgram = "espanso";
>      homepage = "https://espanso.org";
>      license = licenses.gpl3Plus;
> -    maintainers = with maintainers; [ kimat pyrox0 ];
> +    maintainers = with maintainers; [ kimat pyrox0 n8henrie ];
>      platforms = platforms.unix;

I was informed a few hours ago (https://github.com/NixOS/nixpkgs/pull/312654#discussion_r1605794718) that the workaround actually stopped working since half a year ago, I have no idea what changed on the Rust side.
