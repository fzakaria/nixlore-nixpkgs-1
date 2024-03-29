From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ascii-draw: init at 0.3.0
Date: Fri, 29 Mar 2024 21:02:12 +0000
Message-ID: <300045.rc1544869478@nixpkgs.nixlore.dev>
In-Reply-To: <300045.rc1544868701@nixpkgs.nixlore.dev>
References: <300045@nixpkgs.nixlore.dev> <300045.rc1544868701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300045#discussion_r1544869478
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/ascii-draw/package.nix b/pkgs/by-name/as/ascii-draw/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  meta = {
> +    description = "An app to draw diagrams or anything using only ASCII";
> +    homepage = "https://github.com/Nokse22/ascii-draw";
> +    license = lib.licenses.gpl3Plus;
> +    mainProgram = "ascii-draw";
> +    maintainers = with lib.maintainers; [ aleksana ];
> +    platforms = lib.platforms.unix;

oops
