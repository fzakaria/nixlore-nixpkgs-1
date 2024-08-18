From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zelda64recomp: init at 1.2.2
Date: Sun, 18 Aug 2024 11:56:43 +0000
Message-ID: <313013.rc1720960206@nixpkgs.nixlore.dev>
In-Reply-To: <313013.patch.d037d368e01c@nixpkgs.nixlore.dev>
References: <313013@nixpkgs.nixlore.dev> <313013.patch.d037d368e01c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313013#discussion_r1720960206
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/z6/z64decompress/package.nix b/pkgs/by-name/z6/z64decompress/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 -t $out/bin z64decompress
> +
> +    runHook postInstall
> +  '';
> +

```suggestion
  passthru.updateScript = unstableGitUpdater { };

```
