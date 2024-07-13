From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] filebrowser: 2.23.0 -> 2.31.0
Date: Sat, 13 Jul 2024 23:43:33 +0000
Message-ID: <326932.rc1676975062@nixpkgs.nixlore.dev>
In-Reply-To: <326932.patch.37389104d7be@nixpkgs.nixlore.dev>
References: <326932@nixpkgs.nixlore.dev> <326932.patch.37389104d7be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326932#discussion_r1676975062
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/filebrowser/default.nix b/pkgs/applications/networking/filebrowser/default.nix
> @@ -55,7 +55,7 @@ buildGoModule rec {
>      description = "Filebrowser is a web application for managing files and directories";
>      homepage = "https://filebrowser.org";
>      license = licenses.asl20;
> -    maintainers = with maintainers; [ nielsegberts ];
> +    maintainers = with maintainers; [ HritwikSinghal ];

Welcome to the world of nixpkgs pull requests, and great that you want to maintain this package! You need to add yourself to `maintainers/maintainer-list.nix`, else your handle will not resolve :-)

What about the previous maintainer? Do you know that they no longer want to be listed? If not, I'd suggest to just add yourself (in alphabetic order) to them.

I'm not familiar with filebrowser, but this commit looks solid. Thank you for your work!
