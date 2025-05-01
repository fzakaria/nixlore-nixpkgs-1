From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnunet-messenger-cli: init at 0.3.1
Date: Thu, 01 May 2025 16:38:35 +0000
Message-ID: <403256.rc2070491821@nixpkgs.nixlore.dev>
In-Reply-To: <403256.patch.e89b17de0bcd@nixpkgs.nixlore.dev>
References: <403256@nixpkgs.nixlore.dev> <403256.patch.e89b17de0bcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403256#discussion_r2070491821
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnunet-messenger-cli/package.nix b/pkgs/by-name/gn/gnunet-messenger-cli/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    set -euo pipefail
> +
> +    # Hardcoded latest version (update this when a new tag is released)
> +    latest_version="0.3.1"
> +
> +    # Use the update helper
> +    update-source-version gnunet-messenger-cli "$latest_version"
> +  '';

hardcoding the version completely defeats the point of adding an update script fwiw.
