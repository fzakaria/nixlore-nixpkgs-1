From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chatzone-desktop: init at 5.2.1
Date: Sun, 28 Jul 2024 23:12:28 +0000
Message-ID: <311654.rc1694355789@nixpkgs.nixlore.dev>
In-Reply-To: <311654.rc1694319445@nixpkgs.nixlore.dev>
References: <311654@nixpkgs.nixlore.dev> <311654.rc1694319445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311654#discussion_r1694355789
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chatzone-desktop/package.nix b/pkgs/by-name/ch/chatzone-desktop/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  inherit pname version;
> +  src = appimage;
> +
> +  nativeBuildInputs = [ copyDesktopItems makeWrapper ];
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      inherit icon;

Right, done
