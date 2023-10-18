From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bemoji: init at 0.3.0
Date: Wed, 18 Oct 2023 15:17:23 +0000
Message-ID: <261852.rc1364072016@nixpkgs.nixlore.dev>
In-Reply-To: <261852@nixpkgs.nixlore.dev>
References: <261852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261852#discussion_r1364072016
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bemoji/default.nix b/pkgs/applications/misc/bemoji/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    install -D bemoji $out/bin/bemoji
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/marty-oehme/bemoji/";
> +    license = licenses.mit;
> +    description = "Emoji picker with support for bemenu/wofi/rofi/dmenu and wayland/X11";
> +    maintainers = with maintainers; [ laurent-f1z1 ];

set platforms.
