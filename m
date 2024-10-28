From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] earthlyls: init at 0.5.3
Date: Mon, 28 Oct 2024 07:29:32 +0000
Message-ID: <344270.rc1818496860@nixpkgs.nixlore.dev>
In-Reply-To: <344270.patch.6e191af8081e@nixpkgs.nixlore.dev>
References: <344270@nixpkgs.nixlore.dev> <344270.patch.6e191af8081e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344270#discussion_r1818496860
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/earthlyls/package.nix b/pkgs/by-name/ea/earthlyls/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  cargoHash = "sha256-eKBNZiFvIBuNPqDzMOa6J0UR4CIgi9OUowRaFSgi7Fg=";
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +    tests.version = testers.testVersion { package = earthlyls; };
> +  };
> +
> +  meta = with lib; {

`platforms = platforms.linux ++ platforms.darwin;` ?
