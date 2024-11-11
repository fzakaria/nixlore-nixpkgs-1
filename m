From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sportstracker: init at 8.0.1
Date: Mon, 11 Nov 2024 14:48:44 +0000
Message-ID: <300075.rc1836795959@nixpkgs.nixlore.dev>
In-Reply-To: <300075.rc1836702361@nixpkgs.nixlore.dev>
References: <300075@nixpkgs.nixlore.dev> <300075.rc1836702361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300075#discussion_r1836795959
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/sportstracker/package.nix b/pkgs/by-name/sp/sportstracker/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +  wrapGAppsHook3,
> +  gtk3,
> +}:
> +
> +let
> +  jdkWithJFX = jdk21.override {
> +    enableJavaFX = true;
> +    openjfx = openjfx21.override { withWebKit = true; };

Thanks, fixed
