From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gose: init at 0.8.0
Date: Mon, 25 Nov 2024 21:01:33 +0000
Message-ID: <354159.rc1857340966@nixpkgs.nixlore.dev>
In-Reply-To: <354159.rc1857277921@nixpkgs.nixlore.dev>
References: <354159@nixpkgs.nixlore.dev> <354159.rc1857277921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354159#discussion_r1857340966
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gose/package.nix b/pkgs/by-name/go/gose/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  doInstallCheck = true;
> +
> +  prePatch = ''
> +    cp -r ${frontend} frontend/dist
> +  '';
> +
> +  passthru = {
> +    updateScript = gitUpdater {

@FliegendeWurst Thanks, should be now addressed in 6347c8ba51d0
