From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vikunja-frontend: refactor into a FOD
Date: Wed, 20 Dec 2023 22:58:57 +0000
Message-ID: <275736.rc1433261697@nixpkgs.nixlore.dev>
In-Reply-To: <275736.patch.ad53d193fe42@nixpkgs.nixlore.dev>
References: <275736@nixpkgs.nixlore.dev> <275736.patch.ad53d193fe42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275736#discussion_r1433261697
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/vikunja/frontend.nix b/pkgs/servers/web-apps/vikunja/frontend.nix
> @@ -1,26 +1,13 @@
> [...]
> -
> -  installPhase = ''
> -    runHook preInstall
> -
> -    mkdir -p $out/
> -    cp -r * $out/
> +  url = "https://dl.vikunja.io/frontend/${pname}-${version}.zip";
> +  hash = "sha256-mMfK+58nN014ta09/mTbz/6BgQIBj6DqJSPaRtGZ3A8=";

Why is the hash different even if the url didn't change?
