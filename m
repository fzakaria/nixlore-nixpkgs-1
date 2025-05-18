From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karlyriceditor: init at 3.3
Date: Sun, 18 May 2025 08:07:55 +0000
Message-ID: <408147.rc2094426138@nixpkgs.nixlore.dev>
In-Reply-To: <408147.patch.0625ffaf9dce@nixpkgs.nixlore.dev>
References: <408147@nixpkgs.nixlore.dev> <408147.patch.0625ffaf9dce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408147#discussion_r2094426138
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/karlyriceditor/package.nix b/pkgs/by-name/ka/karlyriceditor/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    description = "Edit and synchronize lyrics with karaoke songs in various formats";
> +    homepage = "https://github.com/gyunaev/karlyriceditor";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [
> +      DPDmancul
> +    ];
> +    mainProgram = "karlyricseditor";
> +    platforms = platforms.unix;

```suggestion
  meta = {
    description = "Edit and synchronize lyrics with karaoke songs in various formats";
    homepage = "https://github.com/gyunaev/karlyriceditor";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [
      DPDmancul
    ];
    mainProgram = "karlyricseditor";
    platforms = lib.platforms.unix;
```
