From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.sponsorblock-minimal: init at unstable-2023-08-20
Date: Mon, 11 Dec 2023 11:08:15 +0000
Message-ID: <273387.rc1422311517@nixpkgs.nixlore.dev>
In-Reply-To: <273387.patch.a8ecd7a07a37@nixpkgs.nixlore.dev>
References: <273387@nixpkgs.nixlore.dev> <273387.patch.a8ecd7a07a37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273387#discussion_r1422311517
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/sponsorblock-minimal.nix b/pkgs/applications/video/mpv/scripts/sponsorblock-minimal.nix
> @@ -0,0 +1,33 @@
> [...]
> +    substituteInPlace sponsorblock_minimal.lua \
> +      --replace "curl" "${lib.getExe curl}"
> +  '';
> +
> +  meta = with lib; {
> +    description = "A minimal script to skip sponsored segments of YouTube videos";
> +    homepage = "https://codeberg.org/jouni/mpv_sponsorblock_minimal";
> +    license = licenses.gpl3;

gpl3 is deprecated identifier, use gpl3Only or gpl3Plus
