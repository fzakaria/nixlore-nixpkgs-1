From: "Mephist0phel3s" <Mephist0phel3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Added new Game pkg for War Thunder, an MMO tank/plane/warship simulator with a native linux client.
Date: Sat, 11 Jan 2025 17:52:13 +0000
Message-ID: <372991.rc1912122395@nixpkgs.nixlore.dev>
In-Reply-To: <372991.rc1912114103@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev> <372991.rc1912114103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991#discussion_r1912122395
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
> @@ -0,0 +1,164 @@
> [...]
> +
> +    echo "DEBUG::: Setting libPath for runtime enviroment."
> +    export LD_LIBRARY_PATH="${libPath}:$LD_LIBRARY_PATH"
> +    echo "DEBUG::: Print libPath: $LD_LIBRARY_PATH"
> +
> +    if [ ! -d "$HOME/.aces64/War-Thunder-086d99e" ]; then
> +
> +      echo "DEBUG::: Directory not found. Fuck."

I totally forgot to fix these, i used them as markers mostly during silent fails. Ill fix.
"rebase / squash those commits into one"
Im not sure how to do that just yet as im new to contributing but i will figure it out and do that as well, and read the doc for contributing you provided and fix that as well.
Should i close this merge request and make a new one, or how should i approach?
