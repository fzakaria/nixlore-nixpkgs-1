From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opentelemetry-instrumentation-threading: init at 0.50b0
Date: Sat, 15 Feb 2025 12:46:17 +0000
Message-ID: <379699.rc1957111985@nixpkgs.nixlore.dev>
In-Reply-To: <379699.patch.8249e6ca5deb@nixpkgs.nixlore.dev>
References: <379699@nixpkgs.nixlore.dev> <379699.patch.8249e6ca5deb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379699#discussion_r1957111985
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-threading/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-threading/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    opentelemetry-test-utils
> +    pytestCheckHook
> +  ];
> +
> +  pythonImportsCheck = [ "opentelemetry.instrumentation.threading" ];
> +
> +  meta = opentelemetry-instrumentation.meta // {
> +    homepage = "https://github.com/open-telemetry/opentelemetry-python-contrib/tree/main/instrumentation/${pname}";

same here
