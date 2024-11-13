From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.temporalio: init at 1.11.0
Date: Wed, 13 Nov 2024 00:36:36 +0000
Message-ID: <353720.rc1839084127@nixpkgs.nixlore.dev>
In-Reply-To: <353720.patch.74f7060a723b@nixpkgs.nixlore.dev>
References: <353720@nixpkgs.nixlore.dev> <353720.patch.74f7060a723b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353720#discussion_r1839084127
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/temporalio/default.nix b/pkgs/development/python-modules/temporalio/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    "temporalio"
> +    "temporalio.client"
> +    "temporalio.worker"
> +  ];
> +
> +  meta = {
> +    description = "Temporal Python SDK";
> +    homepage = "https://temporal.io/";

```suggestion
    homepage = "https://temporal.io/";
    changelog = "https://github.com/temporalio/sdk-python/releases/tag/${version}";
```
Adding meta.changelog is useful for future updates.
