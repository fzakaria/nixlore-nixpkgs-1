From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Add YourKit-JavaProfiler
Date: Thu, 06 Jun 2024 17:48:13 +0000
Message-ID: <277811.rc1629980053@nixpkgs.nixlore.dev>
In-Reply-To: <277811.patch.47418c6b9b2e@nixpkgs.nixlore.dev>
References: <277811@nixpkgs.nixlore.dev> <277811.patch.47418c6b9b2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277811#discussion_r1629980053
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yourkit-java/package.nix b/pkgs/by-name/yo/yourkit-java/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +    # gets removed
> +    sed -i -e "/^YD=/isource $out/bin/forbid-desktop-item-creation\\
> +        " \
> +        $out/bin/yourkit-java-profiler
> +
> +    runHook postInstall
> +  '';
> +

```suggestion

  passthru.updateScript = ./update.sh;

```
