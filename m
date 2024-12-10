From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slicer3d: init at 5.6.2
Date: Tue, 10 Dec 2024 22:48:00 +0000
Message-ID: <355116.rc1879022825@nixpkgs.nixlore.dev>
In-Reply-To: <355116.rc1879007825@nixpkgs.nixlore.dev>
References: <355116@nixpkgs.nixlore.dev> <355116.rc1879007825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355116#discussion_r1879022825
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slicer3d/package.nix b/pkgs/by-name/sl/slicer3d/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +        sha256 = "sha256-OUMzGEJI1jyycIqXblfwUzfQO7UMM6owl/9cWnSoUWQ=";
> +      };
> +    }
> +  );
> +
> +  desktopItem = makeDesktopItem {
> +    name = "Slicer3D";
> +    exec = "../Slicer";

Yeah, unless I'm doing something wrong, the top level isn't placed in `$PATH`
I also am unable to move that executable since it refers to other executable relatively. If you don't want a relative path, should I just change it back to `SlicerApp-real`?
