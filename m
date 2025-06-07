From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradia: init at 1.4.3
Date: Sat, 07 Jun 2025 20:35:00 +0000
Message-ID: <414010.rc2134139430@nixpkgs.nixlore.dev>
In-Reply-To: <414010.patch.ffbd6bdb409c@nixpkgs.nixlore.dev>
References: <414010@nixpkgs.nixlore.dev> <414010.patch.ffbd6bdb409c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414010#discussion_r2134139430
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gradia/package.nix b/pkgs/by-name/gr/gradia/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  buildInputs = [
> +    libadwaita
> +    libportal-gtk4
> +  ];
> +
> +  dependencies = with python3Packages; [
> +    pygobject3
> +    pillow

surprising this supposedly works without pygobject, but eh. I have yet to build this version of gradia...
