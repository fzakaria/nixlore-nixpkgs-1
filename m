From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] radarr: build from source
Date: Sun, 08 Jun 2025 16:31:36 +0000
Message-ID: <384974.rc2134762055@nixpkgs.nixlore.dev>
In-Reply-To: <384974.patch.01b810021c75@nixpkgs.nixlore.dev>
References: <384974@nixpkgs.nixlore.dev> <384974.patch.01b810021c75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384974#discussion_r2134762055
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radarr/package.nix b/pkgs/by-name/ra/radarr/package.nix
> @@ -0,0 +1,204 @@
> [...]
> +  meta = {
> +    description = "Usenet/BitTorrent movie downloader";
> +    homepage = "https://radarr.video";
> +    changelog = "https://github.com/Radarr/Radarr/releases/tag/v${version}";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [
> +      edwtjo
> +      purcell

As you implemented the from-source build, would you consider adding yourself as maintainer?
