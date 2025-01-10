From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gatekeeper: 3.18.1 -> 3.18.2
Date: Fri, 10 Jan 2025 14:57:17 +0000
Message-ID: <372540.rc1910490677@nixpkgs.nixlore.dev>
In-Reply-To: <372540.patch.c3a301956277@nixpkgs.nixlore.dev>
References: <372540@nixpkgs.nixlore.dev> <372540.patch.c3a301956277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372540#discussion_r1910490677
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gatekeeper/package.nix b/pkgs/by-name/ga/gatekeeper/package.nix
> @@ -7,13 +7,13 @@
> [...]
>    pname = "gatekeeper";
> -  version = "3.18.1";
> +  version = "3.18.2";
>  
>    src = fetchFromGitHub {
>      owner = "open-policy-agent";
>      repo = "gatekeeper";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```
