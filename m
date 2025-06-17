From: "TBS1996" <TBS1996@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] speki: init at 0.1.0
Date: Tue, 17 Jun 2025 18:25:54 +0000
Message-ID: <417442.rc2152905335@nixpkgs.nixlore.dev>
In-Reply-To: <417442.rc2152407411@nixpkgs.nixlore.dev>
References: <417442@nixpkgs.nixlore.dev> <417442.rc2152407411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417442#discussion_r2152905335
X-GitHub-Login: TBS1996
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/speki/package.nix b/pkgs/by-name/sp/speki/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    xdotool
> +  ];
> +
> +  meta = {
> +    description = "Ontological flashcard app";
> +    license = lib.licenses.gpl3;
> +    maintainers = with lib.maintainers; [ tbs1996 ];
> +    platforms = lib.platforms.all;

added :)
