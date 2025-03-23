From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.openfga-sdk: init at 0.9.1
Date: Sun, 23 Mar 2025 10:42:47 +0000
Message-ID: <391096.rc2009074324@nixpkgs.nixlore.dev>
In-Reply-To: <391096.patch.5840412fdf28@nixpkgs.nixlore.dev>
References: <391096@nixpkgs.nixlore.dev> <391096.patch.5840412fdf28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391096#discussion_r2009074324
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openfga-sdk/default.nix b/pkgs/development/python-modules/openfga-sdk/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    # These fail due to a race condition in the test mocks
> +    "test_client_batch_check_multiple_request"
> +    "test_client_batch_check_multiple_request_fail"
> +  ];
> +
> +  meta = {
> +    changelog = "https://github.com/openfga/python-sdk/blob/v${version}/CHANGELOG.md";
> +    description = "OpenFGA SDK for Python";

```suggestion
    description = "Fine-Grained Authorization solution for Python";
```
The description should offer more information than just the package name.
