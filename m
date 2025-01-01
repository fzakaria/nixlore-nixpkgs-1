From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotube: unify linux and darwin builder
Date: Wed, 01 Jan 2025 22:48:33 +0000
Message-ID: <369695.rc1900472309@nixpkgs.nixlore.dev>
In-Reply-To: <369695.rc1900456688@nixpkgs.nixlore.dev>
References: <369695@nixpkgs.nixlore.dev> <369695.rc1900456688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369695#discussion_r1900472309
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotube/package.nix b/pkgs/by-name/sp/spotube/package.nix
> @@ -20,37 +20,16 @@
> [...]
> -      "aarch64-darwin"
> -      "aarch64-linux"
> -    ];
> -    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> -  };
> -
> -  sources =
> +  passthru.sources =

> IMO in this case `passthru` is a bit more important than in other cases, so it doesn't hurt if it's earlier in the file.
> 
> Though, I don't care that much about it so I'll change it.

True, both ways would have worked indeed. Thanks for changing though :)
