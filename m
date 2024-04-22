From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.python-homeassistant-analytics: init at 0.6.0
Date: Mon, 22 Apr 2024 18:31:54 +0000
Message-ID: <305896.rc1575203369@nixpkgs.nixlore.dev>
In-Reply-To: <305896.patch.5a1d3940b801@nixpkgs.nixlore.dev>
References: <305896@nixpkgs.nixlore.dev> <305896.patch.5a1d3940b801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305896#discussion_r1575203369
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-homeassistant-analytics/default.nix b/pkgs/development/python-modules/python-homeassistant-analytics/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "python_homeassistant_analytics" ];
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/joostlek/python-homeassistant-analytics
> +/releases/tag/v${version}";
> +    description = "Asynchronous Python client for Homeassistant Analytics.";

```suggestion
    description = "Asynchronous Python client for Homeassistant Analytics";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
