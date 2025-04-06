From: "scriptod911" <scriptod911@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedownloadmanager: init at 6.26.1.6177
Date: Sun, 06 Apr 2025 20:34:46 +0000
Message-ID: <396271.rc2030262760@nixpkgs.nixlore.dev>
In-Reply-To: <396271.rc2030239907@nixpkgs.nixlore.dev>
References: <396271@nixpkgs.nixlore.dev> <396271.rc2030239907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396271#discussion_r2030262760
X-GitHub-Login: scriptod911
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freedownloadmanager/package.nix b/pkgs/by-name/fr/freedownloadmanager/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Download manager supporting many protocols";
> +    homepage = "https://www.freedownloadmanager.org";
> +    license = lib.licenses.unfree;
> +    platforms = lib.platforms.linux;

Thank you for that catch, my brain is still not wired to the new deb link. I'd initially broadened it thinking lib.platforms.linux might be standard practice if other arch support was simply untested/unknown for the binary.
