From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] passhole: init at 1.10.0
Date: Mon, 02 Sep 2024 13:42:15 +0000
Message-ID: <338373.rc1740946158@nixpkgs.nixlore.dev>
In-Reply-To: <338373.patch.739b5e739615@nixpkgs.nixlore.dev>
References: <338373@nixpkgs.nixlore.dev> <338373.patch.739b5e739615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338373#discussion_r1740946158
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/passhole/package.nix b/pkgs/by-name/pa/passhole/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  installPhase = ''
> +    mkdir $out
> +    cp -rv ${passhole}/bin $out
> +  '';
> +
> +  meta = with lib; {
> +    description = "A secure hole for your passwords (KeePass CLI)";
> +    homepage = "https://github.com/Evidlo/passhole";

add changelog and mainPrograms here.
