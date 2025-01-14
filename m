From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.fastexcel: init at 0.12.1
Date: Tue, 14 Jan 2025 01:19:03 +0000
Message-ID: <373419.rc1913997343@nixpkgs.nixlore.dev>
In-Reply-To: <373419.patch.9bfe9c98e7cb@nixpkgs.nixlore.dev>
References: <373419@nixpkgs.nixlore.dev> <373419.patch.9bfe9c98e7cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373419#discussion_r1913997343
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastexcel/default.nix b/pkgs/development/python-modules/fastexcel/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +    polars
> +    pytest-mock
> +    pytestCheckHook
> +  ];
> +
> +  meta = {
> +    description = "Fast excel file reader for Python, written in Rust";
> +    homepage = "https://pypi.org/project/fastexcel/";

```suggestion
    homepage = "https://github.com/ToucanToco/fastexcel/";
```
