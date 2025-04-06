From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedownloadmanager: init at 6.26.1.6177
Date: Sun, 06 Apr 2025 21:27:30 +0000
Message-ID: <396271.rc2030276123@nixpkgs.nixlore.dev>
In-Reply-To: <396271.rc2030239907@nixpkgs.nixlore.dev>
References: <396271@nixpkgs.nixlore.dev> <396271.rc2030239907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396271#discussion_r2030276123
X-GitHub-Login: dtomvan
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

Well, even on the regular download on the FDM homepage they explicitly state "64-bit only".
