From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lime3ds: remove; azahar: init at 2120.1
Date: Sat, 22 Mar 2025 23:16:20 +0000
Message-ID: <392184.rc2008969847@nixpkgs.nixlore.dev>
In-Reply-To: <392184.rc2008963522@nixpkgs.nixlore.dev>
References: <392184@nixpkgs.nixlore.dev> <392184.rc2008963522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392184#discussion_r2008969847
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azahar/package.nix b/pkgs/by-name/az/azahar/package.nix
> @@ -0,0 +1,189 @@
> [...]
> +          --prefix LD_LIBRARY_PATH : ${libs}
> +    ''
> +    + optionalString enableQt ''
> +        qtWrapperArgs+=(
> +          --prefix LD_LIBRARY_PATH : ${libs}
> +        )
> +      done
> +    '';

Yes, sorry! I've removed it.
