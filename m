From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] speki: init at 0.1.0
Date: Sat, 21 Jun 2025 16:08:39 +0000
Message-ID: <417442.rc2160073759@nixpkgs.nixlore.dev>
In-Reply-To: <417442.patch.f95deb11280e@nixpkgs.nixlore.dev>
References: <417442@nixpkgs.nixlore.dev> <417442.patch.f95deb11280e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417442#discussion_r2160073759
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/speki/package.nix b/pkgs/by-name/sp/speki/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    gtk3
> +    libsoup_3
> +    webkitgtk_4_1
> +    xdotool
> +  ];
> +
> +  meta = {
> +    description = "Ontological flashcard app";

missing `homepage`. Just make it https://github.com/tbs1996/spekispace in this case
