From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Recyclarr: build from source
Date: Mon, 12 Aug 2024 01:52:58 +0000
Message-ID: <334009.rc1713110368@nixpkgs.nixlore.dev>
In-Reply-To: <334009.patch.aaba7b83709e@nixpkgs.nixlore.dev>
References: <334009@nixpkgs.nixlore.dev> <334009.patch.aaba7b83709e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334009#discussion_r1713110368
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/recyclarr/package.nix b/pkgs/by-name/re/recyclarr/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    ];
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +      "x86_64-darwin"
> +      "aarch64-darwin"
> +    ];
> +  };

let's set mainProgram and sourceProvenance as well?
