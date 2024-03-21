From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpv-osc-modern, modernx, modernx-zydezu: init
Date: Thu, 21 Mar 2024 08:35:00 +0000
Message-ID: <296835.rc1533430709@nixpkgs.nixlore.dev>
In-Reply-To: <296835.patch.8871be39b157@nixpkgs.nixlore.dev>
References: <296835@nixpkgs.nixlore.dev> <296835.patch.8871be39b157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296835#discussion_r1533430709
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/modernx.nix b/pkgs/applications/video/mpv/scripts/modernx.nix
> @@ -0,0 +1,32 @@
> [...]
> +    mkdir -p $out/share/fonts
> +    cp -r *.ttf $out/share/fonts
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    description = "A modern OSC UI replacement for MPV that retains the functionality of the default OSC.";

No `.` in end of `description`.
