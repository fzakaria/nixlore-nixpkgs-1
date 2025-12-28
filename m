From: "qxrein" <qxrein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] waterfox: init at 6.5.6
Date: Sun, 28 Dec 2025 11:49:37 +0000
Message-ID: <388679.rc2649652933@nixpkgs.nixlore.dev>
In-Reply-To: <388679.rc2136057166@nixpkgs.nixlore.dev>
References: <388679@nixpkgs.nixlore.dev> <388679.rc2136057166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388679#discussion_r2649652933
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waterfox/package.nix b/pkgs/by-name/wa/waterfox/package.nix
> @@ -0,0 +1,212 @@
> [...]
> +    downloadPage = "https://github.com/BrowserWorks/Waterfox";
> +    changelog = "https://github.com/BrowserWorks/Waterfox/releases/tag/${version}";
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    license = lib.licenses.mpl20;
> +    platforms = [ "x86_64-linux" ];
> +    maintainers = with lib.maintainers; [
> +      joyfulcat
> +    ];

so this means that there is no one who's willing to take responsibility to actively manage this package?
