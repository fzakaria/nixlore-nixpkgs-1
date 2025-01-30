From: "pta2002" <pta2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent-cli: init at v1.8.24285.1
Date: Thu, 30 Jan 2025 10:56:19 +0000
Message-ID: <376403.rc1935409244@nixpkgs.nixlore.dev>
In-Reply-To: <376403.rc1935355792@nixpkgs.nixlore.dev>
References: <376403@nixpkgs.nixlore.dev> <376403.rc1935355792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376403#discussion_r1935409244
X-GitHub-Login: pta2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qb/qbittorrent-cli/package.nix b/pkgs/by-name/qb/qbittorrent-cli/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  meta = {
> +    description = "Command line interface for qBittorrent";
> +    homepage = "https://github.com/fedarovich/qbittorrent-cli";
> +    changelog = "https://github.com/fedarovich/qbittorrent-cli/releases/tag/v${version}";
> +    license = with lib.licenses; [
> +      mit
> +    ];
> +    platforms = lib.platforms.unix;

Sorry, I'd forgotten to commit 🤦‍♂️ should be done now
