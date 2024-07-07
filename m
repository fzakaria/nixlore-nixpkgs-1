From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keet: 1.2.1 -> 2.2.0
Date: Sun, 07 Jul 2024 14:47:28 +0000
Message-ID: <308337.rc1667709174@nixpkgs.nixlore.dev>
In-Reply-To: <308337.patch.ac2228989a84@nixpkgs.nixlore.dev>
References: <308337@nixpkgs.nixlore.dev> <308337.patch.ac2228989a84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308337#discussion_r1667709174
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/keet/default.nix b/pkgs/applications/networking/instant-messengers/keet/default.nix
> @@ -1,23 +1,31 @@
> [...]
> +  src = fetchzip {
> +    url = "https://keet.io/downloads/${version}/Keet-x64.tar.gz";
> +    hash = "sha256-Sd2aCUvgxdbCb8MtWMcznX2efmL1h9wLT29GG7t3Gzc=";
>    };
>  
> -  appimageContents = appimageTools.extract { inherit pname version src; };
> +  appimageContents = appimageTools.extract {
> +    name = "${pname}-${version}";

```suggestion
```
