From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verso: init at 0-unstable-2025-06-15
Date: Mon, 11 Aug 2025 00:34:32 +0000
Message-ID: <418476.rc2265510150@nixpkgs.nixlore.dev>
In-Reply-To: <418476.rc2265509129@nixpkgs.nixlore.dev>
References: <418476@nixpkgs.nixlore.dev> <418476.rc2265509129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418476#discussion_r2265510150
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/verso/package.nix b/pkgs/by-name/ve/verso/package.nix
> @@ -0,0 +1,151 @@
> [...]
> +    install -Dm644 icons/icon256x256.png $out/share/icons/hicolor/256x256/apps/org.versotile.verso.png
> +
> +    # Install the resource directory into our patched default location
> +    mkdir -p "$out/share/verso"
> +    cp -r ./resources "$out/share/verso/resources"
> +  '';
> +
> +  doCheck = false;

Done
