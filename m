From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supermodel: init at 0-unstable-2024-04-05
Date: Tue, 16 Apr 2024 11:21:19 +0000
Message-ID: <302417.rc1567183546@nixpkgs.nixlore.dev>
In-Reply-To: <302417.rc1567177349@nixpkgs.nixlore.dev>
References: <302417@nixpkgs.nixlore.dev> <302417.rc1567177349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302417#discussion_r1567183546
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/supermodel/package.nix b/pkgs/by-name/su/supermodel/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +      the user running the emulator. To ensure these files are present, move the
> +      configuration and assets as follows:
> +
> +      `cp $out/share/supermodel/Config/Supermodel.ini ~/.config/supermodel/Config/Supermodel.ini`
> +      `cp -r $out/share/supermodel/Assets/* ~/.local/share/supermodel/Assets/`
> +
> +      Then the emulator can be started with:
> +      `supermodel -game-xml-file=$out/share/supermodel/Config/Games.xml /path/to/romset`.

The file passed here is an examplary file from Supermodel, which I ship within the closure for convenience. Some games may require custom files, which is why I'd vouch against wrapping it
