From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opentelemetry-instrumentation-urllib3: init at 0.50b0
Date: Sat, 15 Feb 2025 12:55:15 +0000
Message-ID: <379698.rc1957113195@nixpkgs.nixlore.dev>
In-Reply-To: <379698.patch.8f1066ad2f0f@nixpkgs.nixlore.dev>
References: <379698@nixpkgs.nixlore.dev> <379698.patch.8f1066ad2f0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379698#discussion_r1957113195
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-urllib3/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-urllib3/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    opentelemetry-test-utils
> +    pytestCheckHook
> +  ];
> +
> +  pythonImportsCheck = [ "opentelemetry.instrumentation.urllib3" ];
> +
> +  meta = opentelemetry-instrumentation.meta // {
> +    homepage = "https://github.com/open-telemetry/opentelemetry-python-contrib/tree/main/instrumentation/${pname}";

```suggestion
    homepage = "https://github.com/open-telemetry/opentelemetry-python-contrib/tree/main/instrumentation/opentelemetry-instrumentation-urllib3";
```
