From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rigel-engine: init at 0-unstable-2024-05-26
Date: Sun, 24 Nov 2024 16:13:53 +0000
Message-ID: <358744.rc1855484647@nixpkgs.nixlore.dev>
In-Reply-To: <358744.patch.03a516ee2e33@nixpkgs.nixlore.dev>
References: <358744@nixpkgs.nixlore.dev> <358744.patch.03a516ee2e33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358744#discussion_r1855484647
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rigel-engine/package.nix b/pkgs/by-name/ri/rigel-engine/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    rev = "f05996f9b3ad3b3ea5bb818e49e7977636746343";
> +    hash = "sha256-iZ+eYZxnVqHo4vLeZdoV7TO3fWivCfbAf4F57/fU7aY=";
> +    fetchSubmodules = true;
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    git

in the meantime i build the package on my computer. It seems like the `git` dependency is not necessary. can you please remove it?
