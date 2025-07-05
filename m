From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraria-map-editor: init at 5.0.0-beta15
Date: Sat, 05 Jul 2025 17:22:09 +0000
Message-ID: <422025.rc2187498896@nixpkgs.nixlore.dev>
In-Reply-To: <422025.patch.ca30d64975ba@nixpkgs.nixlore.dev>
References: <422025@nixpkgs.nixlore.dev> <422025.patch.ca30d64975ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422025#discussion_r2187498896
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terraria-map-editor/package.nix b/pkgs/by-name/te/terraria-map-editor/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    dotnet publish \
> +      src/TEdit5/TEdit5.csproj \
> +      --configuration Release \
> +      --runtime linux-x64 \

is there a way for me to parametrize this argument for all nix architectures?
