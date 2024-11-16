From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ndppd: 0.2.5 -> 0.2.6
Date: Sat, 16 Nov 2024 21:58:16 +0000
Message-ID: <355605.rc1845248104@nixpkgs.nixlore.dev>
In-Reply-To: <355605.patch.735020422d66@nixpkgs.nixlore.dev>
References: <355605@nixpkgs.nixlore.dev> <355605.patch.735020422d66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355605#discussion_r1845248104
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nd/ndppd/package.nix b/pkgs/by-name/nd/ndppd/package.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "0.2.6";
>  
>    src = fetchFromGitHub {
>      owner = "DanielAdolfsson";
>      repo = "ndppd";
>      rev = version;
> -    sha256 = "0niri5q9qyyyw5lmjpxk19pv3v4srjvmvyd5k6ks99mvqczjx9c0";
> +    sha256 = "FqOoN7MxewmOxd4SKnOx4W/c3X4Jso/kFdiTzIRqHaw=";

```suggestion
    hash = "sha256-FqOoN7MxewmOxd4SKnOx4W/c3X4Jso/kFdiTzIRqHaw=";
```
