From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simple-live-app: init at 1.7.5
Date: Wed, 11 Dec 2024 17:56:53 +0000
Message-ID: <360620.rc1880661330@nixpkgs.nixlore.dev>
In-Reply-To: <360620@nixpkgs.nixlore.dev>
References: <360620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360620#discussion_r1880661330
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simple_live_app/package.nix b/pkgs/by-name/si/simple_live_app/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +  gitHashes.ns_danmaku = "sha256-Hzp5QsdgBStaPVSHdHul7ZqOhZHQS9dbO+RpC4wMYqo=";
> +
> +  postInstall = ''
> +    install -Dm644 ./assets/logo.png $out/share/pixmaps/simple_live_app.png
> +  '';
> +
> +  extraWrapProgramArgs = ''
> +    --prefix LD_LIBRARY_PATH : "$out/app/${pname}/lib"

pname should not be used here
