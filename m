From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Improve COSMIC support on NixOS
Date: Sun, 29 Dec 2024 13:42:28 +0000
Message-ID: <369113.rc1899134391@nixpkgs.nixlore.dev>
In-Reply-To: <369113.patch.4f94299e0a6a@nixpkgs.nixlore.dev>
References: <369113@nixpkgs.nixlore.dev> <369113.patch.4f94299e0a6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369113#discussion_r1899134391
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-icons/package.nix b/pkgs/by-name/co/cosmic-icons/package.nix
> @@ -1,20 +1,20 @@
> [...]
> -  version = "1.0.0-alpha.3";
> +  version = "1.0.0-alpha.4";
>  
>    src = fetchFromGitHub {
>      owner = "pop-os";
>      repo = "cosmic-icons";
> -    rev = "epoch-1.0.0-alpha.3";
> +    rev = "refs/tags/epoch-1.0.0-alpha.4";

```suggestion
    tag = "epoch-1.0.0-alpha.4";
```
Ditto for every other package.
