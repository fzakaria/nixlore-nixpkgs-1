From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agrep: fix build failure
Date: Sat, 11 May 2024 15:08:51 +0000
Message-ID: <310847.rc1597462488@nixpkgs.nixlore.dev>
In-Reply-To: <310847.patch.6cb3a29b13e2@nixpkgs.nixlore.dev>
References: <310847@nixpkgs.nixlore.dev> <310847.patch.6cb3a29b13e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310847#discussion_r1597462488
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/agrep/default.nix b/pkgs/tools/text/agrep/default.nix
> @@ -1,33 +1,41 @@
> [...]
> -  meta = with lib; {
> +  meta = {
>      description = "Approximate grep for fast fuzzy string searching";
>      mainProgram = "agrep";
>      homepage = "https://www.tgries.de/agrep/";
> -    license = licenses.isc;
> -    platforms = with platforms; linux ++ darwin;
> +    maintainer = with lib.maintainers; [ momeemt ];

```suggestion
    maintainers = with lib.maintainers; [ momeemt ];
```
