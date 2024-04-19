From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steamtinkerlaunch: 12.12 -> 12.12-unstable-2024-05-03
Date: Fri, 19 Apr 2024 10:08:49 +0000
Message-ID: <305277.rc1572144947@nixpkgs.nixlore.dev>
In-Reply-To: <305277.patch.6496a33b4c21@nixpkgs.nixlore.dev>
References: <305277@nixpkgs.nixlore.dev> <305277.patch.6496a33b4c21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305277#discussion_r1572144947
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/steamtinkerlaunch/default.nix b/pkgs/tools/games/steamtinkerlaunch/default.nix
> @@ -56,7 +56,7 @@ stdenv.mkDerivation rec {
>      mainProgram = "steamtinkerlaunch";
>      homepage = "https://github.com/sonic2kk/steamtinkerlaunch";
>      license = licenses.gpl3;
> -    maintainers = with maintainers; [ urandom ];
> +    maintainers = with maintainers; [ surfaceflinger urandom ];

```suggestion
    maintainers = with maintainers; [ urandom surfaceflinger ];
```
