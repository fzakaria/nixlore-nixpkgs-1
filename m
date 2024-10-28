From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrpc: 3.4.0 -> 3.5.0; add systemd user service
Date: Mon, 28 Oct 2024 15:44:44 +0000
Message-ID: <351774.rc1819305661@nixpkgs.nixlore.dev>
In-Reply-To: <351774.rc1818457772@nixpkgs.nixlore.dev>
References: <351774@nixpkgs.nixlore.dev> <351774.rc1818457772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351774#discussion_r1819305661
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arrpc/package.nix b/pkgs/by-name/ar/arrpc/package.nix
> @@ -1,31 +1,39 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "OpenAsar";
>      repo = "arrpc";
> -    # Release commits are not tagged
> -    # release: 3.4.0
> -    rev = "cca93db585dedf8acc1423f5e2db215de95c4c3b";
> -    hash = "sha256-SeegrCgbjfVxG/9xfOcdfbVdDssZOhjBRnDipu6L7Wg=";
> +    rev = version;

Hm, but in the same documentation, it tells me to just use the tag name in `fetchFromGitHub`. I thought maybe the documentation at those places are written by different people, but no, they are introduced in the same commit (d7b62cb6).
