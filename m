From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recaf: init at 4.0-unstable-2024-12-11
Date: Mon, 11 Nov 2024 05:04:46 +0000
Message-ID: <350589.rc1835962918@nixpkgs.nixlore.dev>
In-Reply-To: <350589.rc1835895936@nixpkgs.nixlore.dev>
References: <350589@nixpkgs.nixlore.dev> <350589.rc1835895936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350589#discussion_r1835962918
X-GitHub-Login: Aleksanaa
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

What about these tags? https://github.com/Col-E/Recaf/tags Do they work properly?
