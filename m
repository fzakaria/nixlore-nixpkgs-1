From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.hydrogram: init at 0.1.4
Date: Thu, 04 Apr 2024 08:58:11 +0000
Message-ID: <299966.rc1551272950@nixpkgs.nixlore.dev>
In-Reply-To: <299966.patch.5bd3eeba769d@nixpkgs.nixlore.dev>
References: <299966@nixpkgs.nixlore.dev> <299966.patch.5bd3eeba769d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299966#discussion_r1551272950
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hydrogram/default.nix b/pkgs/development/python-modules/hydrogram/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    "hydrogram"
> +    "hydrogram.errors"
> +    "hydrogram.types"
> +  ];
> +
> +  meta = with lib; {
> +    description =
> +      "Sleek, advanced, and asynchronous Telegram MTProto API framework in Python, designed for fluid user and bot interactions.";

Opinionated change, I prefer when we don't add the "marketing" blabla of upstream.

```suggestion
    description = "Asynchronous Telegram MTProto API framework for fluid user and bot interactions";
```
