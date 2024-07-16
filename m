From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plex-desktop: init at 1.96.0
Date: Tue, 16 Jul 2024 09:24:51 +0000
Message-ID: <323397.rc1679059262@nixpkgs.nixlore.dev>
In-Reply-To: <323397.patch.101f71dce0a2@nixpkgs.nixlore.dev>
References: <323397@nixpkgs.nixlore.dev> <323397.patch.101f71dce0a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323397#discussion_r1679059262
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plex-desktop/update.sh b/pkgs/by-name/pl/plex-desktop/update.sh
> @@ -0,0 +1,84 @@
> [...]
> +
> +echo "Current nix version: $current_nix_version"
> +
> +#
> +# update the nix expression if the versions differ
> +#
> +
> +if [[ "$current_nix_version" = "$upstream_version" ]]; then

```suggestion
if [[ "$current_nix_version" == "$upstream_version" ]]; then
```
