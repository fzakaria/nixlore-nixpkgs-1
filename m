From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umu-launcher[-unwrapped]: init at 1.1.4
Date: Sat, 18 Jan 2025 15:39:10 +0000
Message-ID: <369259.rc1921093478@nixpkgs.nixlore.dev>
In-Reply-To: <369259.rc1920026290@nixpkgs.nixlore.dev>
References: <369259@nixpkgs.nixlore.dev> <369259.rc1920026290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369259#discussion_r1921093478
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umu-launcher-unwrapped/package.nix b/pkgs/by-name/um/umu-launcher-unwrapped/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    owner = "Open-Wine-Components";
> +    repo = "umu-launcher";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-TOsVK6o2V8D7CLzVOkLs8AClrZmlVQTfeii32ZIQCu4=";
> +  };
> +
> +  patches = [
> +    ./makefile-installer-prefix.patch

> Because it doesn't work otherwise, simple as

That's not helpful to anyone who comes by the code to further maintain the derivation. When you contribute to a large scale repository, you need to add comments and commit messages that give context to the decisions made to aid in maintaining it.
