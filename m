From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] deepin desktop environment: 2024.09 update
Date: Tue, 03 Sep 2024 11:17:39 +0000
Message-ID: <338402.rc1741880867@nixpkgs.nixlore.dev>
In-Reply-To: <338402.patch.76c5a31efefa@nixpkgs.nixlore.dev>
References: <338402@nixpkgs.nixlore.dev> <338402.patch.76c5a31efefa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338402#discussion_r1741880867
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/core/dde-api-proxy/default.nix b/pkgs/desktops/deepin/core/dde-api-proxy/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "dde-api-proxy";
> +  version = "1.0.16";
> +
> +  src = fetchFromGitHub {
> +    owner = "linuxdeepin";
> +    repo = pname;

```suggestion
    repo = "dde-api-proxy";
```
