From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amarr: init at 1.6.1
Date: Sun, 07 Sep 2025 14:23:00 +0000
Message-ID: <402558.rc2328706001@nixpkgs.nixlore.dev>
In-Reply-To: <402558.patch.4f396027ef43@nixpkgs.nixlore.dev>
References: <402558@nixpkgs.nixlore.dev> <402558.patch.4f396027ef43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402558#discussion_r2328706001
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amarr/package.nix b/pkgs/by-name/am/amarr/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    maintainers = with lib.maintainers; [
> +      aciceri
> +    ];
> +    mainProgram = "amarr";
> +    platforms = lib.platforms.linux;
> +    sourceProvenance = with lib.sourceTypes; [
> +      fromSource
> +      binaryBytecode

This doesn't seem to pull in any jars, so it should just be fromSource (or leave out the sourceProvenance entirely)
