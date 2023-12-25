From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-releaser: init at 0.1.1
Date: Mon, 25 Dec 2023 12:58:34 +0000
Message-ID: <276698.rc1436084999@nixpkgs.nixlore.dev>
In-Reply-To: <276698.patch.cd8c758a052d@nixpkgs.nixlore.dev>
References: <276698@nixpkgs.nixlore.dev> <276698.patch.cd8c758a052d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276698#discussion_r1436084999
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-releaser/package.nix b/pkgs/by-name/gi/git-releaser/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  vendorHash = "sha256-dTyHKSCEImySu6Tagqvh6jDvgDbOTL0fMUOjFBpp64k=";
> +
> +  ldflags = [ "-X main.version=${version}" ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {

please add `mainProgram` attribute
