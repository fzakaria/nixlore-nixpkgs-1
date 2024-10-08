From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opentelemetry-instrumentation-redis: init at 0.47b0
Date: Tue, 08 Oct 2024 12:00:36 +0000
Message-ID: <347253.rc1791743310@nixpkgs.nixlore.dev>
In-Reply-To: <347253.patch.ea495f966f22@nixpkgs.nixlore.dev>
References: <347253@nixpkgs.nixlore.dev> <347253.patch.ea495f966f22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347253#discussion_r1791743310
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-redis/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-redis/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    fakeredis
> +    opentelemetry-test-utils
> +    pytestCheckHook
> +  ];
> +
> +  passthru.optional-dependencies = {

```suggestion
  optional-dependencies = {
```
