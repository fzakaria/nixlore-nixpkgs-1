From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockpit: 306 -> 307
Date: Mon, 01 Jan 2024 14:34:55 +0000
Message-ID: <277940.rc1439038650@nixpkgs.nixlore.dev>
In-Reply-To: <277940.patch.823ca129c50a@nixpkgs.nixlore.dev>
References: <277940@nixpkgs.nixlore.dev> <277940.patch.823ca129c50a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277940#discussion_r1439038650
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cockpit/package.nix b/pkgs/by-name/co/cockpit/package.nix
> @@ -45,13 +44,14 @@ in
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "cockpit-project";
>      repo = "cockpit";
>      rev = "refs/tags/${version}";
> -    hash = "sha256-RB5RpwFTi//XNIIm/86JR4Jo3q5nuoW6ruH05JSfMSk=";
> +    hash = "sha256-6z3IAEc+qzh02g1uTaO6LdLD09eYE/5P8Gg7KW3jlvY=";
> +    # hash = "sha256-6ELWmGQez47wW5b7J6pfx+Xak0MLI6IXE/9KprrnJzU=";

```suggestion
```
