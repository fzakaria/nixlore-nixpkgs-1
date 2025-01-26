From: "pta2002" <pta2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent-cli: init at v1.8.24285.1
Date: Sun, 26 Jan 2025 02:37:23 +0000
Message-ID: <376403.rc1929645190@nixpkgs.nixlore.dev>
In-Reply-To: <376403.patch.da4b0d1e4410@nixpkgs.nixlore.dev>
References: <376403@nixpkgs.nixlore.dev> <376403.patch.da4b0d1e4410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376403#discussion_r1929645190
X-GitHub-Login: pta2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qb/qbittorrent-cli/package.nix b/pkgs/by-name/qb/qbittorrent-cli/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  dotnetInstallFlags = [
> +    "-f"
> +    "net6"
> +  ];
> +  selfContainedBuild = true;
> +
> +  projectFile = "src/QBittorrent.CommandLineInterface/QBittorrent.CommandLineInterface.csproj";
> +  executables = "qbt";

done!
