From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeipmi: fix build with GCC14
Date: Tue, 24 Dec 2024 14:23:16 +0000
Message-ID: <367923.rc1896787656@nixpkgs.nixlore.dev>
In-Reply-To: <367923.patch.00a8abb5e1dd@nixpkgs.nixlore.dev>
References: <367923@nixpkgs.nixlore.dev> <367923.patch.00a8abb5e1dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367923#discussion_r1896787656
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freeipmi/package.nix b/pkgs/by-name/fr/freeipmi/package.nix
> @@ -30,6 +30,9 @@ stdenv.mkDerivation rec {
>      "ac_cv_file__dev_random=true"
>    ];
>  
> +  # Fix GCC 14 build.

```suggestion
  # Fix GCC 14 build.
  # https://savannah.gnu.org/bugs/?65203
```
