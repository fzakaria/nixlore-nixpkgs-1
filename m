From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] zap: changed to unix platform
Date: Mon, 17 Jun 2024 16:54:48 +0000
Message-ID: <310201.rc1643117818@nixpkgs.nixlore.dev>
In-Reply-To: <310201.patch.14e8a2449eda@nixpkgs.nixlore.dev>
References: <310201@nixpkgs.nixlore.dev> <310201.patch.14e8a2449eda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310201#discussion_r1643117818
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/zap/default.nix b/pkgs/tools/networking/zap/default.nix
> @@ -1,46 +1,84 @@
> [...]
> -
> -    chmod u+x  "$out/bin/${pname}"
> -  '';
> -
>    meta = with lib; {
>      homepage = "https://www.zaproxy.org/";
> -    description = "Java application for web penetration testing";
> +    description = "An open-source web application security scanner";

See #317959
```suggestion
    description = "Open-source web application security scanner";
```
