From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: 0.10.1 -> 0.10.2
Date: Tue, 23 Apr 2024 17:33:59 +0000
Message-ID: <306330.rc1576635342@nixpkgs.nixlore.dev>
In-Reply-To: <306330@nixpkgs.nixlore.dev>
References: <306330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306330#discussion_r1576635342
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/waybar/default.nix b/pkgs/applications/misc/waybar/default.nix
> @@ -71,19 +71,19 @@ let
>    libcava.src = fetchFromGitHub {
>      owner = "LukashonakV";
>      repo = "cava";
> -    rev = "0.10.1";
> +    rev = "0.10.2";

```suggestion
    rev = "0.10.1";
```

I don't think changing this is necessary/relevant
