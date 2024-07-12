From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.opentelemetry-instrumentation-botocore: init at 0.46b0
Date: Fri, 12 Jul 2024 14:38:24 +0000
Message-ID: <326504.rc1676032095@nixpkgs.nixlore.dev>
In-Reply-To: <326504.patch.1cbd18f4a46d@nixpkgs.nixlore.dev>
References: <326504@nixpkgs.nixlore.dev> <326504.patch.1cbd18f4a46d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326504#discussion_r1676032095
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-botocore/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-botocore/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +      botocore
> +    ];
> +    test = [
> +      markupsafe
> +      moto
> +      opentelemetry-instrumentation-botocore
> +      opentelemetry-test-utils
> +    ];

```suggestion
```
Should these dependencies go to `nativeCheckInputs`?
https://github.com/open-telemetry/opentelemetry-python-contrib/blob/38146dd7b4bf8dd35822b218b7cc9531208fdc77/instrumentation/opentelemetry-instrumentation-botocore/pyproject.toml#L33-L36
