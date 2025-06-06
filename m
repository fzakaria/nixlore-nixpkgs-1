From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] air-formatter: 0.6.0 -> 0.7.0
Date: Fri, 06 Jun 2025 22:56:43 +0000
Message-ID: <414590.rc2133033171@nixpkgs.nixlore.dev>
In-Reply-To: <414590.patch.871b5f6e4173@nixpkgs.nixlore.dev>
References: <414590@nixpkgs.nixlore.dev> <414590.patch.871b5f6e4173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414590#discussion_r2133033171
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/air-formatter/package.nix b/pkgs/by-name/ai/air-formatter/package.nix
> @@ -7,20 +7,20 @@
> [...]
>      repo = "air";
>      tag = finalAttrs.version;
> -    hash = "sha256-32/wdz4CFYM/PFVSQiqYErXGHHn2KJyreiQq48vQryY=";
> +    hash = "sha256-jFOhTol5e3TcU217HgcCKutydTePmc5/viilgiJqpqE=";
>    };
>  
>    # Remove duplicate entries from cargo lock
>    cargoPatches = [ ./cargo-lock.patch ];

What's this about?
