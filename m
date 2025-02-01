From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chglog: init at 0.6.2
Date: Sat, 01 Feb 2025 20:30:43 +0000
Message-ID: <376074.rc1938340681@nixpkgs.nixlore.dev>
In-Reply-To: <376074.patch.3f53891ab3f7@nixpkgs.nixlore.dev>
References: <376074@nixpkgs.nixlore.dev> <376074.patch.3f53891ab3f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376074#discussion_r1938340681
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chglog/package.nix b/pkgs/by-name/ch/chglog/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    "-w"
> +    "-X=main.version=${version}"
> +    "-X=main.builtBy=nixpkgs"
> +  ];
> +
> +  meta = {
> +    description = "Changelog management library and tool";
> +    homepage = "https://github.com/goreleaser/chglog";

add changelog if one exists please
