From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] taskwarrior3: fix version and add versionCheckHook test
Date: Sat, 28 Dec 2024 16:53:49 +0000
Message-ID: <368520.rc1898952416@nixpkgs.nixlore.dev>
In-Reply-To: <368520.patch.c5f91fe86cc1@nixpkgs.nixlore.dev>
References: <368520@nixpkgs.nixlore.dev> <368520.patch.c5f91fe86cc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368520#discussion_r1898952416
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taskwarrior3/package.nix b/pkgs/by-name/ta/taskwarrior3/package.nix
> @@ -26,8 +26,8 @@ stdenv.mkDerivation (finalAttrs: {
>    src = fetchFromGitHub {
>      owner = "GothenburgBitFactory";
>      repo = "taskwarrior";
> -    rev = "dcbe916286792e6f5d2d3af3baab79918ebc5f71";
> -    hash = "sha256-jma1BYZugMH+JiX5Xu6VI8ZFn4FBr1NxbNrOHX0bFk0=";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-aKDwRCJ1yopRdsPxnHhgOpSho1i8/dcAurI+XhpSbn4=";

Oh thanks! I counted on `nix-update` to the job for me, even when the current version is "unstable".
