From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sarif-tools: init at 2.0.0
Date: Sun, 14 Apr 2024 22:07:49 +0000
Message-ID: <283208.rc1564950010@nixpkgs.nixlore.dev>
In-Reply-To: <283208.patch.62e48b44c639@nixpkgs.nixlore.dev>
References: <283208@nixpkgs.nixlore.dev> <283208.patch.62e48b44c639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283208#discussion_r1564950010
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sarif-tools/default.nix b/pkgs/development/python-modules/sarif-tools/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A set of command line tools and Python library for working with SARIF files";
> +    homepage = "https://github.com/microsoft/sarif-tools";
> +    changelog = "https://github.com/microsoft/sarif-tools/releases/tag/v${version}";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ puzzlewolf ];
> +    platforms = platforms.all;

```suggestion
```

1. Autoset by Nixpkgs's Python infra
2. Python does not run on all platforms.
