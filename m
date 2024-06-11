From: "cap10morgan" <cap10morgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leiningen: 2.10.0 -> 2.11.2
Date: Tue, 11 Jun 2024 17:32:32 +0000
Message-ID: <288417.rc1635254549@nixpkgs.nixlore.dev>
In-Reply-To: <288417.rc1634498280@nixpkgs.nixlore.dev>
References: <288417@nixpkgs.nixlore.dev> <288417.rc1634498280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288417#discussion_r1635254549
X-GitHub-Login: cap10morgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/leiningen/default.nix b/pkgs/development/tools/build-managers/leiningen/default.nix
> @@ -3,17 +3,16 @@
> [...]
>    };
>  
> -  # Check https://codeberg.org/leiningen/leiningen/releases to get the URL for the new version
>    jarsrc = fetchurl {
> -    url = "https://codeberg.org/attachments/43cebda5-a7c2-405b-b641-5143a00051b5";
> -    hash = "sha256-0nKZutNAdawoZNC9BVn4NcbixHbAsKKDvL21dP2tuzQ=";
> +    url = "https://codeberg.org/leiningen/leiningen/releases/download/${version}/leiningen-${version}-standalone.jar";
> +    hash = "sha256-fTGuI652npJ0OLDNVdFak+faurCf1PwVh3l5Fh4Qh3Q=";

Because there's no need to go manually look up a URL when you can template it w/ the version string as I have done
