From: "freyacodes" <freyacodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poptracker: init at 0.25.7
Date: Tue, 16 Jan 2024 21:00:03 +0000
Message-ID: <280039.rc1454029698@nixpkgs.nixlore.dev>
In-Reply-To: <280039.rc1452951603@nixpkgs.nixlore.dev>
References: <280039@nixpkgs.nixlore.dev> <280039.rc1452951603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280039#discussion_r1454029698
X-GitHub-Login: freyacodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poptracker/package.nix b/pkgs/by-name/po/poptracker/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir $out
> +    cp build/linux-x86_64/poptracker $out
> +    cp -r assets $out/assets

Excellent. Poptracker now works from `nix-shell` :+1:
