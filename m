From: "neoSnakex34" <neoSnakex34@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] waterfox: init at 6.5.6
Date: Wed, 31 Dec 2025 01:38:55 +0000
Message-ID: <388679.rc2654562581@nixpkgs.nixlore.dev>
In-Reply-To: <388679.rc2136057166@nixpkgs.nixlore.dev>
References: <388679@nixpkgs.nixlore.dev> <388679.rc2136057166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388679#discussion_r2654562581
X-GitHub-Login: neoSnakex34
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

Even though I'm not currently using NixOs, I'd like to inform the people interested in waterfox on nix that the flatpak is now officially supported by waterfox team. Of course this would not offer the most "native" experience and the flatpak sandbox is not the best option for a browser but it can provide some sort of an alternative to this committer problem.
