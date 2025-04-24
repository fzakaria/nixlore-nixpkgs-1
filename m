From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ossdmk: init at 1.0.0
Date: Thu, 24 Apr 2025 03:51:28 +0000
Message-ID: <401066.rc2057424223@nixpkgs.nixlore.dev>
In-Reply-To: <401066.patch.c1bce31931e2@nixpkgs.nixlore.dev>
References: <401066@nixpkgs.nixlore.dev> <401066.patch.c1bce31931e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401066#discussion_r2057424223
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/ossdmk/package.nix b/pkgs/by-name/os/ossdmk/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  meta = {
> +    description = "Ontario Secondary School Diploma (OSSD) Mark Calculator CLI Tool";
> +    homepage = "https://github.com/udontur/ossdmk";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ udontur ];
> +    mainProgram = "ossdmk";
> +    platforms = lib.intersectLists lib.platforms.linux lib.platforms.x86;

nothing in the source leads me to believe that this couldn't just be `unix`?
