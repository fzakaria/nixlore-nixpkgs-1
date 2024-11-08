From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpPPPoE: 3.12 -> 4.0 and build kernel mode plugin
Date: Fri, 08 Nov 2024 18:47:54 +0000
Message-ID: <349480.rc1834899797@nixpkgs.nixlore.dev>
In-Reply-To: <349480@nixpkgs.nixlore.dev>
References: <349480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349480#discussion_r1834899797
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/rp-pppoe/default.nix b/pkgs/tools/networking/rp-pppoe/default.nix
> @@ -1,13 +1,15 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "https://www.roaringpenguin.com/files/download/rp-pppoe-${version}.tar.gz";
> -    sha256 = "1hl6rjvplapgsyrap8xj46kc9kqwdlm6ya6gp3lv0ihm0c24wy80";
> +  src = fetchFromGitHub {
> +    owner = "dfskoll";
> +    repo = "rp-pppoe";
> +    rev = "4.0";

```suggestion
    rev = version;
```
