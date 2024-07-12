From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.opentelemetry-instrumentation-botocore: init at 0.46b0
Date: Fri, 12 Jul 2024 14:33:58 +0000
Message-ID: <326504.rc1676024322@nixpkgs.nixlore.dev>
In-Reply-To: <326504.patch.99afac4497c5@nixpkgs.nixlore.dev>
References: <326504@nixpkgs.nixlore.dev> <326504.patch.99afac4497c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326504#discussion_r1676024322
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentelemetry-propagator-aws-xray/default.nix b/pkgs/development/python-modules/opentelemetry-propagator-aws-xray/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  sourceRoot = "${opentelemetry-instrumentation.src.name}/propagator/opentelemetry-propagator-aws-xray";
> +
> +  build-system = [ hatchling ];
> +
> +  dependencies = [ opentelemetry-api ];
> +
> +  checkInputs = [
> +    pytest-benchmark

```suggestion
```
Can we remove the benchmark plugin?
