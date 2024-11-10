From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jpilot: init at 2.0.2
Date: Sun, 10 Nov 2024 03:27:28 +0000
Message-ID: <350040.rc1835568653@nixpkgs.nixlore.dev>
In-Reply-To: <350040.patch.981f762fefc7@nixpkgs.nixlore.dev>
References: <350040@nixpkgs.nixlore.dev> <350040.patch.981f762fefc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350040#discussion_r1835568653
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jp/jpilot/package.nix b/pkgs/by-name/jp/jpilot/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  configureFlags = [ "--with-pilot-prefix=${pilot-link}" ];
> +
> +  meta = {
> +    description = "Desktop organizer software for the Palm Pilot";
> +    homepage = "https://www.jpilot.org/";
> +    license = lib.licenses.gpl2;
> +    maintainers = with lib.maintainers; [ PapayaJackal ];

missing `mainProgram`?
