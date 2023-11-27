From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anyrun: init at 0-unstable-2023-12-01
Date: Mon, 27 Nov 2023 07:08:20 +0000
Message-ID: <270197.rc1405707234@nixpkgs.nixlore.dev>
In-Reply-To: <270197.patch.6f9d07551c58@nixpkgs.nixlore.dev>
References: <270197@nixpkgs.nixlore.dev> <270197.patch.6f9d07551c58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270197#discussion_r1405707234
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anyrun/package.nix b/pkgs/by-name/an/anyrun/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    )
> +  '';
> +
> +  meta = {
> +    description = "A wayland-native, highly customizable runner";
> +    homepage = "https://github.com/kirottu/anyrun";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ eclairevoyant ];

might as well add me here :p
