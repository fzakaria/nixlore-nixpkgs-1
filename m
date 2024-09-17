From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edopro: init
Date: Tue, 17 Sep 2024 22:22:06 +0000
Message-ID: <342365.rc1764091361@nixpkgs.nixlore.dev>
In-Reply-To: <342365.patch.4c518a525d4d@nixpkgs.nixlore.dev>
References: <342365@nixpkgs.nixlore.dev> <342365.patch.4c518a525d4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342365#discussion_r1764091361
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edopro/package.nix b/pkgs/by-name/ed/edopro/package.nix
> @@ -0,0 +1,262 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "The bleeding-edge automatic duel simulator, a fork of the YGOPro client.";
> +    homepage = "https://projectignis.github.io";
> +    changelog = "https://github.com/edo9300/edopro/releases";
> +    license = licenses.agpl3Only;
> +    maintainers = with maintainers; [ redhawk ];
> +    platforms = [ "x86_64-linux" ];

> optional: cross platform discussion

Sounds cool, but I have no hardware I could test anything else on at least. If you have a mac or raspberry pi to test this on, that's your call, but I don't think it needs to block this PR.
