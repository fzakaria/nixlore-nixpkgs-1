From: "StarryReverie" <StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ugm: init at 1.4.0
Date: Fri, 09 Feb 2024 12:14:54 +0000
Message-ID: <287467.rc1484243935@nixpkgs.nixlore.dev>
In-Reply-To: <287467.rc1484209698@nixpkgs.nixlore.dev>
References: <287467@nixpkgs.nixlore.dev> <287467.rc1484209698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287467#discussion_r1484243935
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ug/ugm/package.nix b/pkgs/by-name/ug/ugm/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  meta = with lib; {
> +    description = "A terminal based UNIX user and group browser";
> +    homepage = "https://github.com/ariasmn/ugm";
> +    license = licenses.mit;
> +    mainProgram = "ugm";
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [ oo-infty ];
> +    sourceProvenance = with sourceTypes; [ fromSource ];

Fixed.
