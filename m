From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] _1password-gui: Allow Linux and Darwin versions to move separately
Date: Wed, 19 Mar 2025 17:43:11 +0000
Message-ID: <390872.rc2003912667@nixpkgs.nixlore.dev>
In-Reply-To: <390872.patch.b958615808bc@nixpkgs.nixlore.dev>
References: <390872@nixpkgs.nixlore.dev> <390872.patch.b958615808bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390872#discussion_r2003912667
X-GitHub-Login: khaneliman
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

Do these still need to be nested under `stable` and `beta` since we use that to check the `versions.json` from the derivation?
