From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiramisu: 2.0-unstable-2023-03-29 -> 2.0.20240610
Date: Sat, 11 Jan 2025 12:32:47 +0000
Message-ID: <372917.rc1912005263@nixpkgs.nixlore.dev>
In-Reply-To: <372917.patch.6b30c2f7ead5@nixpkgs.nixlore.dev>
References: <372917@nixpkgs.nixlore.dev> <372917.patch.6b30c2f7ead5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372917#discussion_r1912005263
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tiramisu/package.nix b/pkgs/by-name/ti/tiramisu/package.nix
> @@ -10,12 +10,11 @@
> [...]
> -  version = "2.0-unstable-2023-03-29";
> +  version = "2.0.20240610";
>  
>    src = fetchFromGitHub {
>      owner = "Sweets";
>      repo = "tiramisu";
> -    # FIXME: use the current HEAD commit as upstream has no releases since 2021
>      rev = "5dddd83abd695bfa15640047a97a08ff0a8d9f9b";

Might as well do this:

```suggestion
    tag = version;
```
