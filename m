From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hachimarupop: init at 2022.07.12
Date: Sat, 18 Nov 2023 20:10:42 +0000
Message-ID: <267767.rc1398265473@nixpkgs.nixlore.dev>
In-Reply-To: <267767.rc1398213405@nixpkgs.nixlore.dev>
References: <267767@nixpkgs.nixlore.dev> <267767.rc1398213405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267767#discussion_r1398265473
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hachimarupop/package.nix b/pkgs/by-name/ha/hachimarupop/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/noriokanisawa/HachiMaruPop";
> +    description = "A cute, Japanese font";
> +    license = lib.licenses.ofl;
> +    maintainers = with lib.maintainers; [ AndersonTorres ];

@WolfangAukang i see.
what happened was, i was seeing a merge conflict here listing this particular maintainer (and altered package name using dashes), figured someone else might have edited my PR (not sure how), and rolled with it, accepting what i considered to be their changes.
i'm open to changing it again tho.
