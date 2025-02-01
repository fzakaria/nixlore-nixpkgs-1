From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calligraplan: init at 3.3.0
Date: Sat, 01 Feb 2025 20:25:50 +0000
Message-ID: <376426.rc1938340138@nixpkgs.nixlore.dev>
In-Reply-To: <376426.patch.8612d22fc7fb@nixpkgs.nixlore.dev>
References: <376426@nixpkgs.nixlore.dev> <376426.patch.8612d22fc7fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376426#discussion_r1938340138
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/calligraplan/package.nix b/pkgs/by-name/ca/calligraplan/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://www.calligra.org/plan/";
> +    license = lib.licenses.gpl2Only;
> +    platforms = lib.platforms.unix;
> +    maintainers = with lib.maintainers; [ bot-wxt1221 ];
> +    description = "Project Management Application";
> +    mainProgram = "";

add the name of the binary
