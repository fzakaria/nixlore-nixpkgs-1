From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex-htpc: init at 1.71.1
Date: Sun, 17 Aug 2025 21:56:29 +0000
Message-ID: <400661.rc2281034760@nixpkgs.nixlore.dev>
In-Reply-To: <400661.patch.05d1ce858b12@nixpkgs.nixlore.dev>
References: <400661@nixpkgs.nixlore.dev> <400661.patch.05d1ce858b12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400661#discussion_r2281034760
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plex-htpc/package.nix b/pkgs/by-name/pl/plex-htpc/package.nix
> @@ -0,0 +1,162 @@
> [...]
> +      Plex HTPC for Linux is your client for playing on your Linux computer
> +      connected to the big screen. It features a 10-foot interface with a
> +      powerful playback engine.
> +    '';
> +    maintainers = with lib.maintainers; [ detroyejr ];
> +    license = lib.licenses.unfree;
> +    platforms = [ "x86_64-linux" ];
> +    mainProgram = "plex-htpc";

```suggestion
    mainProgram = "plex-htpc";
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
```
