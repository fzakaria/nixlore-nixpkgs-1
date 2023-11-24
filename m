From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] satty: init at 0.7.0
Date: Fri, 24 Nov 2023 08:09:21 +0000
Message-ID: <268980.rc1404052859@nixpkgs.nixlore.dev>
In-Reply-To: <268980.rc1402478411@nixpkgs.nixlore.dev>
References: <268980@nixpkgs.nixlore.dev> <268980.rc1402478411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268980#discussion_r1404052859
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/satty/package.nix b/pkgs/by-name/sa/satty/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    glib
> +    gtk4
> +    libadwaita
> +    pango
> +  ];
> +
> +  meta = with lib; {
> +    description = "Satty - A Screenshot Annotation Tool inspired by Swappy and Flameshot";

Applied and squashed
