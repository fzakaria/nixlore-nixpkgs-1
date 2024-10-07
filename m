From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opentelemetry-instrumentation-requests: init at 0.47b0
Date: Mon, 07 Oct 2024 13:01:32 +0000
Message-ID: <347049.rc1790183714@nixpkgs.nixlore.dev>
In-Reply-To: <347049.patch.70495ce19e88@nixpkgs.nixlore.dev>
References: <347049@nixpkgs.nixlore.dev> <347049.patch.70495ce19e88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347049#discussion_r1790183714
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-requests/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-requests/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    opentelemetry-test-utils
> +    pytestCheckHook
> +  ];
> +
> +  checkInputs = [
> +    httpretty

```suggestion
    httpretty
```
Besides this, LGTM.
