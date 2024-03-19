From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcast-receiver: init at 1.0.14; nixos/fcast-receiver: init module
Date: Tue, 19 Mar 2024 16:08:34 +0000
Message-ID: <283513.rc1530685221@nixpkgs.nixlore.dev>
In-Reply-To: <283513.patch.642a1dd450a2@nixpkgs.nixlore.dev>
References: <283513@nixpkgs.nixlore.dev> <283513.patch.642a1dd450a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283513#discussion_r1530685221
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcast-receiver/package.nix b/pkgs/by-name/fc/fcast-receiver/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = pname;
> +      desktopName = "FCast Receiver";
> +      genericName = "Media Streaming Receiver";
> +      exec = "fcast-receiver";
> +      icon = "fcast-receiver";
> +      comment = meta.description;

Changes to meta should not trigger rebuilds
