From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steamtinkerlaunch: 12.12 -> 12.12-unstable-2024-05-03
Date: Fri, 19 Apr 2024 10:08:15 +0000
Message-ID: <305277.rc1572144383@nixpkgs.nixlore.dev>
In-Reply-To: <305277.patch.6496a33b4c21@nixpkgs.nixlore.dev>
References: <305277@nixpkgs.nixlore.dev> <305277.patch.6496a33b4c21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305277#discussion_r1572144383
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/steamtinkerlaunch/default.nix b/pkgs/tools/games/steamtinkerlaunch/default.nix
> @@ -16,13 +16,13 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "steamtinkerlaunch";
> -  version = "12.12";
> +  version = "0-unstable-2024-04-14";
>  
>    src = fetchFromGitHub {
>      owner = "sonic2kk";
>      repo = pname;

```suggestion
    repo = "steamtinkerlaunch";
```

Please also remove `rec`.
