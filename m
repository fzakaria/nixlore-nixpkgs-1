From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muse-sounds-manager: init at 1.1.0.587
Date: Sun, 15 Sep 2024 15:09:12 +0000
Message-ID: <341856.rc1760070702@nixpkgs.nixlore.dev>
In-Reply-To: <341856.patch.026662eb8e2f@nixpkgs.nixlore.dev>
References: <341856@nixpkgs.nixlore.dev> <341856.patch.026662eb8e2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341856#discussion_r1760070702
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/muse-sounds-manager/package.nix b/pkgs/by-name/mu/muse-sounds-manager/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Manage MuseScore Libraries";
> +    homepage = "https://musescore.org/";
> +    license = licenses.unfree;
> +    maintainers = with maintainers; [ orivej ];
> +    platforms = platforms.linux;

```suggestion
    license = lib.licenses.unfree;
    maintainers = with lib.maintainers; [ orivej ];
    platforms = lib.platforms.linux;
```
