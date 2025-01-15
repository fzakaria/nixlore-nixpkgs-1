From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notonoto: fix font installation issues, notonoto-hs: init at 0.0.3
Date: Wed, 15 Jan 2025 20:52:41 +0000
Message-ID: <359496.rc1917320067@nixpkgs.nixlore.dev>
In-Reply-To: <359496.patch.eab9d148d22e@nixpkgs.nixlore.dev>
References: <359496@nixpkgs.nixlore.dev> <359496.patch.eab9d148d22e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359496#discussion_r1917320067
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/notonoto/package.nix b/pkgs/by-name/no/notonoto/package.nix
> @@ -1,33 +1,30 @@
> [...]
>      runHook postInstall
>    '';
> -
>    meta = {
>      description = "Programming font that combines Noto Sans Mono and Noto Sans JP";
>      homepage = "https://github.com/yuru7/NOTONOTO";
>      license = lib.licenses.ofl;
>      maintainers = with lib.maintainers; [ genga898 ];

```suggestion
    maintainers = with lib.maintainers; [ genga898 ];
    platforms = lib.platforms.all;
```
