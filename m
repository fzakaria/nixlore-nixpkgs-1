From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.markitdown: init at 0-unstable-2024-12-18
Date: Tue, 17 Dec 2024 06:49:19 +0000
Message-ID: <365681.rc1887984715@nixpkgs.nixlore.dev>
In-Reply-To: <365681.patch.eb0f6a6d7e9c@nixpkgs.nixlore.dev>
References: <365681@nixpkgs.nixlore.dev> <365681.patch.eb0f6a6d7e9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365681#discussion_r1887984715
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/funk/default.nix b/pkgs/development/python-modules/funk/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  pythonImportsCheck = [
> +    "funk"
> +  ];
> +
> +  meta = {
> +    description = "A mocking framework for Python, influenced by JMock";
> +    homepage = "https://github.com/mwilliamson/funk";
> +    changelog = "https://github.com/mwilliamson/funk/blob/${src.rev}/NEWS";

```suggestion
    changelog = "https://github.com/mwilliamson/funk/blob/${src.tag}/NEWS";
```
