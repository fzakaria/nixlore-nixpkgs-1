From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] _86Box: bring roms together
Date: Thu, 21 Mar 2024 12:08:11 +0000
Message-ID: <288072.rc1533777314@nixpkgs.nixlore.dev>
In-Reply-To: <288072.rc1533393786@nixpkgs.nixlore.dev>
References: <288072@nixpkgs.nixlore.dev> <288072.rc1533393786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288072#discussion_r1533777314
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/86box/default.nix b/pkgs/applications/emulators/86box/default.nix
> @@ -67,6 +80,7 @@ stdenv.mkDerivation rec {
>    in
>    ''
>      wrapProgram $out/bin/86Box \
> +      --unset QT_PLUGIN_PATH \
>        "''${qtWrapperArgs[@]}" \
>        --prefix ${libPathVar} : "${libPath}"
>    '';

Done and working.
