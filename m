From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: remove a bunch of unmaintained and old packages
Date: Sat, 14 Sep 2024 16:25:30 +0000
Message-ID: <341837.rc1759761680@nixpkgs.nixlore.dev>
In-Reply-To: <341837.rc1759760232@nixpkgs.nixlore.dev>
References: <341837@nixpkgs.nixlore.dev> <341837.rc1759760232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341837#discussion_r1759761680
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gcolor3/default.nix b/pkgs/applications/graphics/gcolor3/default.nix
> @@ -1,56 +0,0 @@
> [...]
> -  '';
> -
> -  meta = with lib; {
> -    description = "Simple color chooser written in GTK3";
> -    mainProgram = "gcolor3";
> -    homepage = "https://gitlab.gnome.org/World/gcolor3";
> -    license = licenses.gpl2Plus;
> -    maintainers = [ ];

Also there's gcolor2 which I forgot to remove. Do you think there's any reason to keep it?
