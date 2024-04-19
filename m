From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dogedns: init at 0.2.6
Date: Fri, 19 Apr 2024 10:33:23 +0000
Message-ID: <305139.rc1572173628@nixpkgs.nixlore.dev>
In-Reply-To: <305139.patch.6ec76d93988e@nixpkgs.nixlore.dev>
References: <305139@nixpkgs.nixlore.dev> <305139.patch.6ec76d93988e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305139#discussion_r1572173628
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dogedns/package.nix b/pkgs/by-name/do/dogedns/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    ++ lib.optionals stdenv.isDarwin [ Security ];
> +
> +
> +  meta = with lib; {
> +    description = "Reviving A command-line DNS client";
> +    homepage = "https://github.com/Dj-Codeman/doge";
> +    license = licenses.eupl12;
> +    mainProgram = "doge";

You usually have to add yourself to maintainers. See https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes
