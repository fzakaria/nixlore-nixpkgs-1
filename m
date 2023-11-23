From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bloaty: 1.1 -> unstable-2023-11-06
Date: Thu, 23 Nov 2023 10:01:35 +0000
Message-ID: <268380.rc1403157790@nixpkgs.nixlore.dev>
In-Reply-To: <268380.patch.c20eff42cfbc@nixpkgs.nixlore.dev>
References: <268380@nixpkgs.nixlore.dev> <268380.patch.c20eff42cfbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268380#discussion_r1403157790
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/bloaty/default.nix b/pkgs/development/tools/bloaty/default.nix
> @@ -1,14 +1,15 @@
> [...]
>    pname = "bloaty";
>  
>    src = fetchFromGitHub {
>      owner = "google";
>      repo = "bloaty";
> -    rev = "v${version}";
> -    sha256 = "1556gb8gb8jwf5mwxppcqz3mp269b5jhd51kj341iqkbn27zzngk";
> +    # no version since 1.1 in 2020

```suggestion
```
