From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] gn: modernize; add marcin-serwin and emilylange to maintainers; 0-unstable-2025-04-28 -> 0-unstable-2025-06-19
Date: Thu, 24 Jul 2025 15:23:07 +0000
Message-ID: <419337.rc2228843230@nixpkgs.nixlore.dev>
In-Reply-To: <419337.patch.28cefc6266c4@nixpkgs.nixlore.dev>
References: <419337@nixpkgs.nixlore.dev> <419337.patch.28cefc6266c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419337#discussion_r2228843230
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gn/package.nix b/pkgs/by-name/gn/gn/package.nix
> @@ -1,10 +1,82 @@
> [...]
> +
> +  meta = {
> +    description = "Meta-build system that generates build files for Ninja";
> +    mainProgram = "gn";
> +    homepage = "https://gn.googlesource.com/gn";
> +    license = lib.licenses.bsd3;
> +    platforms = lib.platforms.unix;
> +    maintainers = with lib.maintainers; [

I wouldn't mind being added to this as well, due to my involvement in `chromium`. It's up to you though, no hard feelings if you don't want to add me :)
