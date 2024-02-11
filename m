From: "purrpurrn" <purrpurrn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.memo: init at 0-unstable-2023-10-31
Date: Sun, 11 Feb 2024 18:48:13 +0000
Message-ID: <288105.rc1485644663@nixpkgs.nixlore.dev>
In-Reply-To: <288105.rc1485643221@nixpkgs.nixlore.dev>
References: <288105@nixpkgs.nixlore.dev> <288105.rc1485643221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288105#discussion_r1485644663
X-GitHub-Login: purrpurrn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/memo.nix b/pkgs/applications/video/mpv/scripts/memo.nix
> @@ -0,0 +1,34 @@
> [...]
> +    mkdir -p $out/share/mpv/scripts
> +    cp -r memo.lua $out/share/mpv/scripts
> +  '';
> +
> +  meta = with lib; {
> +    description = "A recent files menu for mpv.";
> +    homepage = "https://github.com/po5/memo";
> +    license = licenses.gpl3;

Sorry, I meant gpl3Only.
