From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.philips_airpurifier_coap: init at 0.28.0, python3Packages.aioairctrl: init at 0.2.5
Date: Tue, 03 Dec 2024 18:48:23 +0000
Message-ID: <359651.rc1868234251@nixpkgs.nixlore.dev>
In-Reply-To: <359651.patch.b7ee10f46614@nixpkgs.nixlore.dev>
References: <359651@nixpkgs.nixlore.dev> <359651.patch.b7ee10f46614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359651#discussion_r1868234251
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioairctrl/default.nix b/pkgs/development/python-modules/aioairctrl/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    pycryptodomex
> +  ];
> +
> +  pythonImportsCheck = [ "aioairctrl" ];
> +
> +  meta = {
> +    description = "Library for controlling Philips air purifiers (using encrypted CoAP)";
> +    homepage = "https://pypi.org/project/aioairctrl/";

```suggestion
    homepage = "https://github.com/kongo09/aioairctrl";
```
