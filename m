From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonarr: build from source
Date: Thu, 04 Jul 2024 11:27:36 +0000
Message-ID: <291640.rc1665571402@nixpkgs.nixlore.dev>
In-Reply-To: <291640.rc1651373536@nixpkgs.nixlore.dev>
References: <291640@nixpkgs.nixlore.dev> <291640.rc1651373536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291640#discussion_r1665571402
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sonarr/package.nix b/pkgs/by-name/so/sonarr/package.nix
> @@ -0,0 +1,161 @@
> [...]
> +      ./update.py;
> +  };
> +
> +  meta = {
> +    description = "Smart PVR for newsgroup and bittorrent users";
> +    homepage = "https://sonarr.tv";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ fadenb purcell tie ];

Yes, I’m, unfortunately, stuck with Sonarr 😅
It’s sad that it’s not fully self-hostable (it requires skyhook.sonarr.tv to be up and reachable for operation), but there are no other alternatives with comparable feature set, so it’s an important piece of infrastructure for me.

I don’t think there would be any non-trivial maintenance with source build aside from occasionally bumping .NET version, but feel free to ping me if there are any issues (besides, ofborg will ping me anyway).
