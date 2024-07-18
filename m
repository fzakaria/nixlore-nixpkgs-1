From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.langchain-openai: init at 0.1.17
Date: Thu, 18 Jul 2024 20:54:53 +0000
Message-ID: <328207.rc1683493107@nixpkgs.nixlore.dev>
In-Reply-To: <328207.patch.3b81fc1460d6@nixpkgs.nixlore.dev>
References: <328207@nixpkgs.nixlore.dev> <328207.patch.3b81fc1460d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328207#discussion_r1683493107
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-openai/default.nix b/pkgs/development/python-modules/langchain-openai/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +    syrupy
> +    toml
> +  ];
> +
> +  pytestFlagsArray = [ "tests/unit_tests" ];
> +
> +  disabledTests = [
> +    # These tests have network access

```suggestion
    # These tests require network access
```
