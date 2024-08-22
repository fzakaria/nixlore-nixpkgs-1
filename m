From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Recyclarr: build from source
Date: Thu, 22 Aug 2024 12:17:42 +0000
Message-ID: <334009.rc1726946619@nixpkgs.nixlore.dev>
In-Reply-To: <334009.patch.18ebd72b859b@nixpkgs.nixlore.dev>
References: <334009@nixpkgs.nixlore.dev> <334009.patch.18ebd72b859b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334009#discussion_r1726946619
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/recyclarr/default.nix b/pkgs/tools/video/recyclarr/default.nix
> @@ -1,91 +1,83 @@
> [...]
> +  version = "7.1.1";
> 
> -  src = fetchurl {
> -    url = "https://github.com/recyclarr/recyclarr/releases/download/v${version}/recyclarr-${os}-${arch}.tar.xz";
> -    inherit hash;
> +  src = fetchFromGitHub {
> +    owner = "recyclarr";
> +    repo = pname;

```suggestion
    repo = "recyclarr";
```
