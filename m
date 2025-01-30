From: "pta2002" <pta2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent-cli: init at v1.8.24285.1
Date: Thu, 30 Jan 2025 09:28:45 +0000
Message-ID: <376403.rc1935282770@nixpkgs.nixlore.dev>
In-Reply-To: <376403.rc1935121428@nixpkgs.nixlore.dev>
References: <376403@nixpkgs.nixlore.dev> <376403.rc1935121428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376403#discussion_r1935282770
X-GitHub-Login: pta2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qb/qbittorrent-cli/package.nix b/pkgs/by-name/qb/qbittorrent-cli/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    "-f"
> +    "net6"
> +  ];
> +  selfContainedBuild = true;
> +
> +  projectFile = "src/QBittorrent.CommandLineInterface/QBittorrent.CommandLineInterface.csproj";
> +  executables = [ "qbt" ];
> +

done!
