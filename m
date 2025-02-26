From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] .editorconfig: Format .bash files like .sh
Date: Wed, 26 Feb 2025 22:53:43 +0000
Message-ID: <354885.rc1972540190@nixpkgs.nixlore.dev>
In-Reply-To: <354885.rc1968828182@nixpkgs.nixlore.dev>
References: <354885@nixpkgs.nixlore.dev> <354885.rc1968828182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354885#discussion_r1972540190
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/bootstrap-files/refresh-tarballs.bash b/maintainers/scripts/bootstrap-files/refresh-tarballs.bash
> @@ -232,50 +232,50 @@ for target in "${targets[@]}"; do
> [...]
> +                [[ $? -ne 0 ]] && die "Failed to get the hash for '$p'"
> +                sri=$(nix-hash --to-sri "sha256:$sha256")
> +                [[ $? -ne 0 ]] && die "Failed to convert '$sha256' hash to an SRI form"
> +            fi
> +
> +            # individual file entries
> +            cat <<EOF
> +$attr = import <nix/fetchurl.nix> {

Ok, interesting!

Since you don't feel like sharing (am I wrong?), are you expecting someone here to fix the issue for you ?
