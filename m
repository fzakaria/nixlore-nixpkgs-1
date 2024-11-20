From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discordchatexporter-desktop: init at 2.44
Date: Wed, 20 Nov 2024 18:48:57 +0000
Message-ID: <353864.rc1850822174@nixpkgs.nixlore.dev>
In-Reply-To: <353864.patch.e9f84d2f01bd@nixpkgs.nixlore.dev>
References: <353864@nixpkgs.nixlore.dev> <353864.patch.e9f84d2f01bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353864#discussion_r1850822174
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/discordchatexporter-desktop/package.nix b/pkgs/by-name/di/discordchatexporter-desktop/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  projectFile = "DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj";
> +  nugetDeps = ./deps.nix;
> +  dotnet-sdk = dotnetCorePackages.sdk_8_0;
> +  dotnet-runtime = dotnetCorePackages.runtime_8_0;
> +
> +  # I hate this. Gladly suggest improvements... dotnet format doesn't want to do it
> +  postPatch = ''

Please use a patch instead
