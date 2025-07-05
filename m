From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraria-map-editor: init at 5.0.0-beta15
Date: Sat, 05 Jul 2025 17:15:45 +0000
Message-ID: <422025.rc2187479558@nixpkgs.nixlore.dev>
In-Reply-To: <422025.patch.ca30d64975ba@nixpkgs.nixlore.dev>
References: <422025@nixpkgs.nixlore.dev> <422025.patch.ca30d64975ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422025#discussion_r2187479558
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terraria-map-editor/package.nix b/pkgs/by-name/te/terraria-map-editor/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  dotnet-sdk = dotnetCorePackages.sdk_9_0;
> +  dotnet-runtime = dotnetCorePackages.runtime_9_0;
> +  projectFile = [ "src/TEdit.sln" ];
> +  nugetDeps = ./deps.json;
> +  selfContainedBuild = true;
> +
> +
> +  buildInputs = [

i remember this addition solving a dependency error but i just removed it and it works
