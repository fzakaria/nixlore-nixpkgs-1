From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] radarr: build from source
Date: Sat, 14 Jun 2025 20:14:40 +0000
Message-ID: <384974.rc2147272875@nixpkgs.nixlore.dev>
In-Reply-To: <384974.rc2134763372@nixpkgs.nixlore.dev>
References: <384974@nixpkgs.nixlore.dev> <384974.rc2134763372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384974#discussion_r2147272875
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/servarr-ffmpeg/package.nix b/pkgs/by-name/se/servarr-ffmpeg/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +  withX264 = false;
> +  withX265 = false;
> +  withXml2 = false;
> +  withXvid = false;
> +  withZimg = false;
> +  withZlib = false;
> +  withZvbi = false;
> +}).overrideAttrs

I'll assume that this is fine in its current state, as it closely resembles the jellyfin-ffmpeg package.
