From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devhub: init at 0.120.0
Date: Fri, 22 Nov 2024 11:47:39 +0000
Message-ID: <324499.rc1853794580@nixpkgs.nixlore.dev>
In-Reply-To: <324499.patch.9ae5c4310534@nixpkgs.nixlore.dev>
References: <324499@nixpkgs.nixlore.dev> <324499.patch.9ae5c4310534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324499#discussion_r1853794580
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devhub/package.nix b/pkgs/by-name/de/devhub/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +      runHook postInstall
> +    '';
> +
> +  }
> +else
> +  appimageTools.wrapType2 {
> +    inherit pname version src meta;
> +

You probably need to replace AppRun with the program name in the desktop file.
