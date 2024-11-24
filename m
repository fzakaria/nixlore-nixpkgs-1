From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discordchatexporter-desktop: init at 2.44
Date: Sun, 24 Nov 2024 15:41:54 +0000
Message-ID: <353864.rc1855478387@nixpkgs.nixlore.dev>
In-Reply-To: <353864.patch.e9f84d2f01bd@nixpkgs.nixlore.dev>
References: <353864@nixpkgs.nixlore.dev> <353864.patch.e9f84d2f01bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353864#discussion_r1855478387
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/discordchatexporter-desktop/package.nix b/pkgs/by-name/di/discordchatexporter-desktop/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  '';
> +
> +  passthru = {
> +    updateScript = ./updater.sh;
> +    tests.version = testers.testVersion {
> +      package = discordchatexporter-desktop;
> +      version = "v${version}";
> +    };

This is a desktop application.
```suggestion
```
