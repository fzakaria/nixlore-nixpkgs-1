From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muse-sounds-manager: init at 1.1.0.587
Date: Mon, 16 Sep 2024 07:56:09 +0000
Message-ID: <341856.rc1760691049@nixpkgs.nixlore.dev>
In-Reply-To: <341856.patch.026662eb8e2f@nixpkgs.nixlore.dev>
References: <341856@nixpkgs.nixlore.dev> <341856.patch.026662eb8e2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341856#discussion_r1760691049
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/muse-sounds-manager/package.nix b/pkgs/by-name/mu/muse-sounds-manager/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Manage Muse Sounds (Muse Hub) libraries for MuseScore";
> +    homepage = "https://musescore.org/";
> +    license = lib.licenses.unfree;
> +    maintainers = with lib.maintainers; [ orivej ];
> +    platforms = [ "x86_64-linux" ];

missing `mainProgram` and `sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ]`
