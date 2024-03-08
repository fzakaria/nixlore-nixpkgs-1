From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clipse: init at 0.0.6
Date: Fri, 08 Mar 2024 02:25:14 +0000
Message-ID: <293722.rc1517085290@nixpkgs.nixlore.dev>
In-Reply-To: <293722.rc1516813736@nixpkgs.nixlore.dev>
References: <293722@nixpkgs.nixlore.dev> <293722.rc1516813736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293722#discussion_r1517085290
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clipse/package.nix b/pkgs/by-name/cl/clipse/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  meta = {
> +    description = "A useful clipboard manager TUI for Unix";
> +    homepage = "https://github.com/savedra1/clipse";
> +    license = lib.licenses.mit;
> +    mainProgram = "clipse";
> +    maintainers = [ lib.maintainers.savedra1 ];
> +    platforms = lib.platforms.unix;

TIL. I wasn't aware of that, thanks for pointing this out, @SuperSandro2000 and apologies to you, @savedra1, for having created extra work for you.
