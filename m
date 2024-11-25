From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] okms-cli: init at 0.1.2
Date: Mon, 25 Nov 2024 08:18:29 +0000
Message-ID: <355475.rc1856066948@nixpkgs.nixlore.dev>
In-Reply-To: <355475.patch.d6aa244edf62@nixpkgs.nixlore.dev>
References: <355475@nixpkgs.nixlore.dev> <355475.patch.d6aa244edf62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355475#discussion_r1856066948
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15410,6 +15410,10 @@ with pkgs;
>    obs-studio-plugins = recurseIntoAttrs (callPackage ../applications/video/obs-studio/plugins {});
>    wrapOBS = callPackage ../applications/video/obs-studio/wrapper.nix { };
>  
> +  okms-cli = callPackage ../by-name/ok/okms-cli/package.nix {
> +    buildGoModule = buildGo123Module;

I think most packages just use a specific version directly, but this also works
