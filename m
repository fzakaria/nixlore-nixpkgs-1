From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slicer3d: init at 5.6.2
Date: Tue, 10 Dec 2024 20:04:14 +0000
Message-ID: <355116.rc1878755831@nixpkgs.nixlore.dev>
In-Reply-To: <355116.rc1877820252@nixpkgs.nixlore.dev>
References: <355116@nixpkgs.nixlore.dev> <355116.rc1877820252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355116#discussion_r1878755831
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/slicer3d/default.nix b/pkgs/applications/science/biology/slicer3d/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +        sha256 = "sha256-OUMzGEJI1jyycIqXblfwUzfQO7UMM6owl/9cWnSoUWQ=";
> +      };
> +    }
> +  );
> +
> +  desktopItem = makeDesktopItem {
> +    name = "Slicer3D";
> +    exec = "SlicerApp-real";

There's another executable called `Slicer` that isn't in `$out/bin` but just `$out`, which is what I meant to put there.
Not sure why I put Slicer3D though. I changed `desktopItem` to point to the `Slicer` executable and I'll fix those in the next push
