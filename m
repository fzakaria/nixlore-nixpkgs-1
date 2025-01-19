From: "GKHWB" <GKHWB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin-tui: init at v1.0.5
Date: Sun, 19 Jan 2025 13:51:57 +0000
Message-ID: <374176.rc1921560173@nixpkgs.nixlore.dev>
In-Reply-To: <374176.rc1921486420@nixpkgs.nixlore.dev>
References: <374176@nixpkgs.nixlore.dev> <374176.rc1921486420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374176#discussion_r1921560173
X-GitHub-Login: GKHWB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jellyfin-tui/package.nix b/pkgs/by-name/je/jellyfin-tui/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "dhonus";
> +    repo = "jellyfin-tui";
> +    tag = lib.strings.concatStrings [
> +      "v"
> +      version
> +    ];

Not really sure how this didn't occur to me, gonna chalk it up to a tired brainfart last night lol
Thanks for being patient with me
