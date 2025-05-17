From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-pijul: init
Date: Sat, 17 May 2025 21:04:08 +0000
Message-ID: <405600.rc2094209367@nixpkgs.nixlore.dev>
In-Reply-To: <405600.patch.38ccce56602d@nixpkgs.nixlore.dev>
References: <405600@nixpkgs.nixlore.dev> <405600.patch.38ccce56602d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405600#discussion_r2094209367
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchpijul/nix-prefetch-pijul b/pkgs/build-support/fetchpijul/nix-prefetch-pijul
> @@ -0,0 +1,139 @@
> [...]
> +fi
> +cat <<EOF
> +	"path": "$final_path",
> +	$(json_escape "$hash_algo"): $(json_escape "$hash"),
> +	"hash": "$(nix-hash --to-sri --type "$hash_algo" "$hash")"
> +}
> +EOF
> +# vim: noet ci pi sts=0

Is this directive necessary?
