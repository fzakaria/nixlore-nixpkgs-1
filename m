From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ppp: 2.5.0 -> 2.5.1
Date: Wed, 16 Oct 2024 03:29:00 +0000
Message-ID: <342814.rc1802290869@nixpkgs.nixlore.dev>
In-Reply-To: <342814.patch.d52bf4c66d9b@nixpkgs.nixlore.dev>
References: <342814@nixpkgs.nixlore.dev> <342814.patch.d52bf4c66d9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342814#discussion_r1802290869
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ppp/default.nix b/pkgs/tools/networking/ppp/default.nix
> @@ -11,14 +11,14 @@
> [...]
>    pname = "ppp";
>  
>    src = fetchFromGitHub {
>      owner = "ppp-project";
>      repo = pname;
>      rev = "ppp-${version}";
> -    sha256 = "sha256-J7udiLiJiJ1PzNxD+XYAUPXZ+ABGXt2U3hSFUWJXe94=";
> +    sha256 = "sha256-sjaBFP/A63+ycuZm3bxOxAAxMrVHZZFED2Uq8rBapdo=";

```suggestion
    hash = "sha256-sjaBFP/A63+ycuZm3bxOxAAxMrVHZZFED2Uq8rBapdo=";
```
