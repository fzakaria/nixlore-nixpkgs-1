From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.python-logging-loki: init at 0.3.1
Date: Fri, 07 Jun 2024 08:05:38 +0000
Message-ID: <317319.rc1630811511@nixpkgs.nixlore.dev>
In-Reply-To: <317319.patch.29dad86f17c3@nixpkgs.nixlore.dev>
References: <317319@nixpkgs.nixlore.dev> <317319.patch.29dad86f17c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317319#discussion_r1630811511
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-logging-loki/default.nix b/pkgs/development/python-modules/python-logging-loki/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  # Considering that the package has not been updated since 2019, it is likely that this test is broken
> +  disabledTests = [ "test_can_build_tags_from_converting_dict" ];
> +
> +  pythonImportsCheck = [ "logging_loki" ];
> +
> +  meta = with lib; {
> +    description = "Python logging handler for Loki";
> +    homepage = "https://github.com/GreyZmeem/python-logging-loki";

```suggestion
    homepage = "https://github.com/GreyZmeem/python-logging-loki";
    changelog = "https://github.com/GreyZmeem/python-logging-loki/releases/tag/v${version}";
```
