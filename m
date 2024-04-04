From: "zebreus" <zebreus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sarif-tools: init at 2.0.0
Date: Thu, 04 Apr 2024 23:42:06 +0000
Message-ID: <283208.rc1552592781@nixpkgs.nixlore.dev>
In-Reply-To: <283208.patch.62e48b44c639@nixpkgs.nixlore.dev>
References: <283208@nixpkgs.nixlore.dev> <283208.patch.62e48b44c639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283208#discussion_r1552592781
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sarif-tools/default.nix b/pkgs/development/python-modules/sarif-tools/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "sarif"
> +  ];
> +
> +  meta = with lib; {
> +    description = "A set of command line tools and Python library for working with SARIF files";
> +    homepage = "https://github.com/microsoft/sarif-tools";

```suggestion
    homepage = "https://github.com/microsoft/sarif-tools";
    changelog = "https://github.com/microsoft/sarif-tools/releases/tag/v${version}";
```
