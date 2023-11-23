From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.videoclip: init at 0-unstable-2024-03-08
Date: Thu, 23 Nov 2023 04:16:59 +0000
Message-ID: <269272.rc1402901450@nixpkgs.nixlore.dev>
In-Reply-To: <269272.patch.a8e2eae54c71@nixpkgs.nixlore.dev>
References: <269272@nixpkgs.nixlore.dev> <269272.patch.a8e2eae54c71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269272#discussion_r1402901450
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/videoclip.nix b/pkgs/applications/video/mpv/scripts/videoclip.nix
> @@ -0,0 +1,51 @@
> [...]
> +  '';
> +
> +  passthru.scriptName = "videoclip";
> +
> +  meta = with lib; {
> +    description = "Easily create videoclips with mpv.";
> +    homepage = "https://github.com/Ajatt-Tools/videoclip";
> +    license = licenses.gpl3;

please use a valid identifier (gpl3Only or gpl3Plus as per upstream)
