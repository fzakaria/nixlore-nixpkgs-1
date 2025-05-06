From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jai: init at 0.2.010
Date: Tue, 06 May 2025 07:07:07 +0000
Message-ID: <403469.rc2074850153@nixpkgs.nixlore.dev>
In-Reply-To: <403469.patch.5c28ddb1e5db@nixpkgs.nixlore.dev>
References: <403469@nixpkgs.nixlore.dev> <403469.patch.5c28ddb1e5db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403469#discussion_r2074850153
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jai/package.nix b/pkgs/by-name/ja/jai/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +      name = zipName;
> +      sha256 = "sha256-7S0DFvmiKEvmCT12ukwLu+SSitk4y6BuS6WWCImeOhc=";
> +    };
> +    nativeBuildInputs = [ unzip ];
> +    buildCommand = "unzip $src -d $out";
> +  };
> +  meta = {
> +    description = "General-purpose statically-typed imperative programming language";

Not to beat a dead horse, but I'd like to (very quickly) revisit this. Was the original description you added (that is, "Powerful language to write efficient reliable software in simple ways"), the upstream/official description? Or one of your own?

If it was upstreams, I'd personally lean towards using theirs. We don't exist to moderate how packages choose to advertise themselves.
