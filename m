From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] _1password-gui: Allow Linux and Darwin versions to move separately
Date: Wed, 19 Mar 2025 18:10:04 +0000
Message-ID: <390872.rc2003959301@nixpkgs.nixlore.dev>
In-Reply-To: <390872.rc2003912667@nixpkgs.nixlore.dev>
References: <390872@nixpkgs.nixlore.dev> <390872.rc2003912667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390872#discussion_r2003959301
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/1password-gui/versions.json b/pkgs/applications/misc/1password-gui/versions.json
> @@ -1,9 +1,6 @@
> [...]
> -
> -  "beta": {
> -    "version": "8.10.68-12.BETA"
> -  }
> +  "stable-linux": "8.10.68",
> +  "stable-darwin": "8.10.68",
> +  "beta-linux":"8.10.68-12.BETA",
> +  "beta-darwin": "8.10.68-12.BETA"

git workspace juggling went bad and I forgot to include the change to `default.nix`.

I opted for keeping the `jq` query readable and handling the `channel-os` key composition in Nix.
