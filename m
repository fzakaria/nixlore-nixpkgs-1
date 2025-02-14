From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steel: init at 0.6.0-unstable-2025-02-27
Date: Fri, 14 Feb 2025 20:35:01 +0000
Message-ID: <380503.rc1956689700@nixpkgs.nixlore.dev>
In-Reply-To: <380503.rc1956675950@nixpkgs.nixlore.dev>
References: <380503@nixpkgs.nixlore.dev> <380503.rc1956675950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380503#discussion_r1956689700
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steel/package.nix b/pkgs/by-name/st/steel/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +
> +      read tag
> +      test "$tag" = "0" && tag="$version"; echo "$tag"
> +    '';
> +  };
> +
> +  meta = {
> +    description = "An embedded scheme interpreter in Rust";

Nice catch! Thanks.
