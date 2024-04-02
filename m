From: "terrorbyte" <terrorbyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voidmap: init at 1.1.5-unstable-2023-09-13
Date: Tue, 02 Apr 2024 18:52:57 +0000
Message-ID: <300804.rc1548409926@nixpkgs.nixlore.dev>
In-Reply-To: <300804.rc1547858505@nixpkgs.nixlore.dev>
References: <300804@nixpkgs.nixlore.dev> <300804.rc1547858505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300804#discussion_r1548409926
X-GitHub-Login: terrorbyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voidmap/package.nix b/pkgs/by-name/vo/voidmap/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +  doCheck = false;
> +
> +  meta = {
> +    description = "A terminal-based personal organizer";
> +    homepage = "https://github.com/void-rs/void";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ poptart ];
> +    platforms = lib.platforms.linux;

Whoops missed that in the required meta attributes. Added! :+1:
