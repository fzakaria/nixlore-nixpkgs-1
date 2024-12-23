From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] py-spy: 0.3.14-unstable-2024-02-27 -> 0.4.0
Date: Mon, 23 Dec 2024 02:12:06 +0000
Message-ID: <355161.rc1895161170@nixpkgs.nixlore.dev>
In-Reply-To: <355161.patch.8bb5bde895ae@nixpkgs.nixlore.dev>
References: <355161@nixpkgs.nixlore.dev> <355161.patch.8bb5bde895ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355161#discussion_r1895161170
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/py-spy/default.nix b/pkgs/development/tools/py-spy/default.nix
> @@ -9,21 +9,18 @@
> [...]
> +  version = "0.4.0";
>  
>    src = fetchFromGitHub {
>      owner = "benfred";
>      repo = "py-spy";
> -    rev = "8dd54929106916a3c961cc57c1172793ce126180";
> -    hash = "sha256-rrngOqlXIJXbh3A7OBEcgoakZyyuvlHHXhWo3/1BRpY=";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
