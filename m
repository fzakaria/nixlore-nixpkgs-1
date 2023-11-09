From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.ionoscloud: init at 6.1.8
Date: Thu, 09 Nov 2023 03:44:49 +0000
Message-ID: <266263.rc1387450209@nixpkgs.nixlore.dev>
In-Reply-To: <266263.patch.0590b13a4de1@nixpkgs.nixlore.dev>
References: <266263@nixpkgs.nixlore.dev> <266263.patch.0590b13a4de1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266263#discussion_r1387450209
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ionoscloud/default.nix b/pkgs/development/python-modules/ionoscloud/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "ionoscloud"
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/ionos-cloud/sdk-python";
> +    description = "Python API client for ionoscloud";

```suggestion
    description = "Python API client for ionoscloud";
    changelog = "https://github.com/ionos-cloud/sdk-python/blob/v${version}/docs/CHANGELOG.md";
```
Adding changelog is useful for future updates.
