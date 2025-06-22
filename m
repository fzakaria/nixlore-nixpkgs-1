From: "linuxissuper" <linuxissuper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chicago95-gtk-theme: init at 3.0.1
Date: Sun, 22 Jun 2025 10:59:45 +0000
Message-ID: <418440.rc2160300335@nixpkgs.nixlore.dev>
In-Reply-To: <418440.rc2160203305@nixpkgs.nixlore.dev>
References: <418440@nixpkgs.nixlore.dev> <418440.rc2160203305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418440#discussion_r2160300335
X-GitHub-Login: linuxissuper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chicago95-gtk-theme/package.nix b/pkgs/by-name/ch/chicago95-gtk-theme/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    runHook preInstall
> +    mkdir -p $out/share/themes
> +    cp -a Theme/Chicago95 $out/share/themes
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "A rendition of everyone's favorite 1995 Microsoft operating system for Linux";

I don't really care but that is the about text from the repository, why change?
