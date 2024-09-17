From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ani-cli: only add the player to the PATH as a fallback, format, add diniamo as a maintainer
Date: Tue, 17 Sep 2024 21:12:44 +0000
Message-ID: <339034.rc1764022866@nixpkgs.nixlore.dev>
In-Reply-To: <339034.rc1764011161@nixpkgs.nixlore.dev>
References: <339034@nixpkgs.nixlore.dev> <339034.rc1764011161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339034#discussion_r1764022866
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/ani-cli/default.nix b/pkgs/applications/video/ani-cli/default.nix
> @@ -1,63 +1,72 @@
> [...]
> +  runtimeInputs = [
> +    gnugrep
> +    gnused
> +    curl
> +    fzf
> +    ffmpeg
> +    aria2
> +  ] ++ lib.optional chromecastSupport catt ++ lib.optional syncSupport syncplay;

Same here, I don't like the added complexity.
