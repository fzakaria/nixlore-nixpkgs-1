From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpv-osc-modern, modernx, modernx-zydezu: init
Date: Thu, 21 Mar 2024 08:35:40 +0000
Message-ID: <296835.rc1533431479@nixpkgs.nixlore.dev>
In-Reply-To: <296835.patch.320550f17a21@nixpkgs.nixlore.dev>
References: <296835@nixpkgs.nixlore.dev> <296835.patch.320550f17a21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296835#discussion_r1533431479
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/mpv-osc-modern.nix b/pkgs/applications/video/mpv/scripts/mpv-osc-modern.nix
> @@ -0,0 +1,32 @@
> [...]
> +    mkdir -p $out/share/fonts
> +    cp -r *.ttf $out/share/fonts
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    description = "Another MPV OSC Script.";

And here.
