From: "omentic" <omentic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plasma6: mark dolphin + spectacle as optional packages & reorganize dependencies
Date: Mon, 13 May 2024 15:43:28 +0000
Message-ID: <309127.rc1598688699@nixpkgs.nixlore.dev>
In-Reply-To: <309127.rc1598346800@nixpkgs.nixlore.dev>
References: <309127@nixpkgs.nixlore.dev> <309127.rc1598346800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309127#discussion_r1598688699
X-GitHub-Login: omentic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
> @@ -87,30 +88,27 @@ in {
> [...]
> +        polkit-kde-agent-1 # polkit auth ui
>          plasma-desktop
>          plasma-workspace
> -
> -        # Crash handler
> -        drkonqi
> +        drkonqi # crash handler
> +        kde-inotify-survey # handles running out of inodes

kde-inotify-survey? It warns the user when they run out of inodes, no?
