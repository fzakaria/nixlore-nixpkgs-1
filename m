From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Mon, 05 Feb 2024 18:38:51 +0000
Message-ID: <286522.rc1478723764@nixpkgs.nixlore.dev>
In-Reply-To: <286522.rc1478631523@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev> <286522.rc1478631523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#discussion_r1478723764
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/misc/krdp/default.nix b/pkgs/kde/misc/krdp/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Library and examples for creating an RDP server";
> +    homepage = "https://invent.kde.org/plasma/krdp";
> +    license = with licenses; [cc0 lgpl21Only lgpl3Only lgpl3Plus];
> +    mainProgram = "krdp";
> +    platforms = platforms.all;

Linux, even, as it relies on xdg-portal.
