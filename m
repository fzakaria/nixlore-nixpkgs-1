From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-zulip-bridge: init at 0.4.1
Date: Mon, 09 Sep 2024 07:45:57 +0000
Message-ID: <337953.rc1749741479@nixpkgs.nixlore.dev>
In-Reply-To: <337953@nixpkgs.nixlore.dev>
References: <337953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337953#discussion_r1749741479
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/matrixzulipbridge/default.nix b/pkgs/development/python-modules/matrixzulipbridge/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "matrixzulipbridge"
> +  ];
> +
> +  meta = {
> +    description = "A puppeting Matrix - Zulip bridge";

```suggestion
    description = "Matrix puppeting appservice bridge for Zulip";
```

Not starting with `A`
