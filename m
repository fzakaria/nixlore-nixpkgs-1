From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plakar: init at 0.4.23-alpha
Date: Tue, 04 Feb 2025 16:51:30 +0000
Message-ID: <379376.rc1941546357@nixpkgs.nixlore.dev>
In-Reply-To: <379376.patch.b8e70bc94338@nixpkgs.nixlore.dev>
References: <379376@nixpkgs.nixlore.dev> <379376.patch.b8e70bc94338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379376#discussion_r1941546357
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plakar/package.nix b/pkgs/by-name/pl/plakar/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/PlakarKorp/plakar";
> +    description = "plakar is a backup solution";
> +    license = licenses.isc;
> +    maintainers = with maintainers; [ heph2 ];
> +    platforms = platforms.all;
> +  };

Movement seems to be going towards the removal of `with lib;` everywhere (#208242), FYI.
