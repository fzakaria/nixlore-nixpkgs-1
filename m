From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gssp-recoll: init at 1.1.3
Date: Tue, 27 May 2025 15:43:27 +0000
Message-ID: <411382.rc2109548936@nixpkgs.nixlore.dev>
In-Reply-To: <411382.patch.d7b7a0d16ecf@nixpkgs.nixlore.dev>
References: <411382@nixpkgs.nixlore.dev> <411382.patch.d7b7a0d16ecf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411382#discussion_r2109548936
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gs/gssp-recoll/package.nix b/pkgs/by-name/gs/gssp-recoll/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  meta = {
> +    description = "GNOME Shell Search Provider for Recoll";
> +    homepage = "https://www.recoll.org";
> +    downloadPage = "https://www.recoll.org//pages/download.html";
> +    license = with pkgs.lib.licenses; [ gpl2Plus ];
> +    mainProgram = "gssp-recoll.py";
> +    platforms = pkgs.lib.platforms.linux;
> +    maintainer = with pkgs.lib.maintainers; [ zenmaya ];

```suggestion
    license = lib.licenses.gpl2Plus;
    mainProgram = "gssp-recoll.py";
    platforms = lib.platforms.linux;
    maintainers = with lib.maintainers; [ zenmaya ];
```
