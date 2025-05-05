From: "OluchiTheAnalyst" <OluchiTheAnalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnunet-messenger-cli: init at 0.3.1
Date: Mon, 05 May 2025 08:15:55 +0000
Message-ID: <403256.rc2073025869@nixpkgs.nixlore.dev>
In-Reply-To: <403256.rc2070492048@nixpkgs.nixlore.dev>
References: <403256@nixpkgs.nixlore.dev> <403256.rc2070492048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403256#discussion_r2073025869
X-GitHub-Login: OluchiTheAnalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libgnunetchat/package.nix b/pkgs/by-name/li/libgnunetchat/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +    set -eu -o pipefail
> +
> +    latest_tag="0.5.3"  # Use the latest tag fetched earlier
> +
> +    echo "Latest version is $latest_tag"
> +    update-source-version libgnunetchat "$latest_tag"
> +  '';

@ethancedwards8 ready for review.
i had to remove the ` nix-update-script ` as it isn't working
