From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lomiri.lomiri-wallpapers: init at 20.04.0
Date: Sat, 20 Jan 2024 15:44:31 +0000
Message-ID: <279454.rc1460508213@nixpkgs.nixlore.dev>
In-Reply-To: <279454.rc1460109004@nixpkgs.nixlore.dev>
References: <279454@nixpkgs.nixlore.dev> <279454.rc1460109004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279454#discussion_r1460508213
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/data/lomiri-wallpapers/default.nix b/pkgs/desktops/lomiri/data/lomiri-wallpapers/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = gitUpdater { };
> +
> +  meta = with lib; {
> +    description = "Wallpapers for the Lomiri Operating Environment, gathered from people of the Ubuntu Touch / UBports community";
> +    homepage = "https://gitlab.com/ubports/development/core/lomiri-wallpapers";

Even better yeah
