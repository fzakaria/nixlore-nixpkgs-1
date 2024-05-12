From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] zap: changed to unix platform
Date: Sun, 12 May 2024 07:59:20 +0000
Message-ID: <310201.rc1597576323@nixpkgs.nixlore.dev>
In-Reply-To: <310201.patch.14e8a2449eda@nixpkgs.nixlore.dev>
References: <310201@nixpkgs.nixlore.dev> <310201.patch.14e8a2449eda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310201#discussion_r1597576323
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/zap/default.nix b/pkgs/tools/networking/zap/default.nix
> @@ -1,46 +1,79 @@
> [...]
> -    chmod u+x  "$out/bin/${pname}"
> -  '';
> -
>    meta = with lib; {
> -    homepage = "https://www.owasp.org/index.php/ZAP";
> -    description = "Java application for web penetration testing";
> +    homepage = "https://www.zaproxy.org/";
> +    description = "Zed Attack Proxy (ZAP) is an open-source web application security scanner";

```suggestion
    description = "An open-source web application security scanner";
```
