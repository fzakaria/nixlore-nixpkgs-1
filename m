From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opentelemetry-instrumentation-sqlalchemy: init at 0.50b0
Date: Sat, 15 Mar 2025 13:55:49 +0000
Message-ID: <379424.rc1996868003@nixpkgs.nixlore.dev>
In-Reply-To: <379424.patch.02e56bc14ba9@nixpkgs.nixlore.dev>
References: <379424@nixpkgs.nixlore.dev> <379424.patch.02e56bc14ba9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379424#discussion_r1996868003
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-sqlalchemy/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-sqlalchemy/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    pytestCheckHook
> +  ];
> +
> +  pythonImportsCheck = [ "opentelemetry.instrumentation.sqlalchemy" ];
> +
> +  meta = opentelemetry-instrumentation.meta // {
> +    homepage = "https://github.com/open-telemetry/opentelemetry-python-contrib/tree/main/instrumentation/opentelemetry-instrumentation-sqlalchemy";
> +    description = "sqlalchemy instrumentation for OpenTelemetry";

```suggestion
    description = "SQLAlchemy instrumentation for OpenTelemetry";
```
to comply with style guide for meta.description
