From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zelda64recomp: init at 1.2.2
Date: Sat, 17 Aug 2024 13:55:15 +0000
Message-ID: <313013.rc1720780313@nixpkgs.nixlore.dev>
In-Reply-To: <313013@nixpkgs.nixlore.dev>
References: <313013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313013#discussion_r1720780313
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/n6/n64recomp/package.nix b/pkgs/by-name/n6/n64recomp/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    runHook preInstall
> +
> +    install -Dm755 -t $out/bin N64Recomp
> +    install -Dm755 -t $out/bin RSPRecomp
> +
> +    runHook postInstall
> +  '';
> +

Add an update script, unstableGitUpdater should do its job just fine.
