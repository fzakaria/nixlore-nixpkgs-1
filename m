From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_spotube:_3.8.3_=E2=86=92_3.9.0_|_add_aarch64-li?= =?utf-8?q?nux_support.?=
Date: Mon, 30 Dec 2024 21:00:33 +0000
Message-ID: <368631.rc1899789125@nixpkgs.nixlore.dev>
In-Reply-To: <368631.rc1899769341@nixpkgs.nixlore.dev>
References: <368631@nixpkgs.nixlore.dev> <368631.rc1899769341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368631#discussion_r1899789125
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotube/package.nix b/pkgs/by-name/sp/spotube/package.nix
> @@ -121,5 +126,26 @@ let
>            --prefix PATH : ${lib.makeBinPath [ xdg-user-dirs ]}
>      '';
>    };
> +
> +  meta = with lib; {

> I have changed direct on GitHub, im gonna do it by git now, the title can be spotube: 3.8.3 → 3.9.0 | add aarch64-linux support?

I think it's fine. Though I am not 100% sure about using |
 I usually use ,
