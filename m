From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Thu, 04 Jan 2024 01:37:23 +0000
Message-ID: <274052.rc1441181384@nixpkgs.nixlore.dev>
In-Reply-To: <274052.r1803316313@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.r1803316313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1441181384
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/draupnir/default.nix b/pkgs/servers/draupnir/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +      echo "Copying built matrix-sdk-crypto-nodejs modules to package..."
> +      cp -a ${matrix-sdk-crypto-nodejs}/lib/node_modules/* node_modules/
> +      echo "Adding version.txt..."
> +      mkdir -p deps/draupnir/
> +      echo "${version}-nix" > deps/draupnir/version.txt
> +      echo "Running postBuild..."
> +      runHook postBuild
> +    '';

The indentation here is off, compared to other phases.
