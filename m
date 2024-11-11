From: "nartsisss" <nartsisss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recaf: init at 4.0-unstable-2024-12-11
Date: Mon, 11 Nov 2024 04:16:12 +0000
Message-ID: <350589.rc1835932888@nixpkgs.nixlore.dev>
In-Reply-To: <350589.rc1835895936@nixpkgs.nixlore.dev>
References: <350589@nixpkgs.nixlore.dev> <350589.rc1835895936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350589#discussion_r1835932888
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/recaf/package.nix b/pkgs/by-name/re/recaf/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +  gradle,
> +  makeWrapper,
> +  makeDesktopItem,
> +  copyDesktopItems,
> +}:
> +let
> +  pname = "recaf";
> +  version = "4.0.0-SNAPSHOT";

There is currently no stable release. The project has a snapshot (unstable) version https://github.com/Col-E/Recaf/blob/40ecd657bc52670789f59d7c5fe266fa5940c6ef/build.gradle#L9
