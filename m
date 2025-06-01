From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib: Add documentation for `mkOverride`
Date: Sun, 01 Jun 2025 18:18:12 +0000
Message-ID: <412746.rc2119392738@nixpkgs.nixlore.dev>
In-Reply-To: <412746.patch.84c4dbc7652d@nixpkgs.nixlore.dev>
References: <412746@nixpkgs.nixlore.dev> <412746.patch.84c4dbc7652d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412746#discussion_r2119392738
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1377,6 +1377,41 @@ let
> [...]
> +  /**
> +    Overrides the previous value of a NixOS option by changing its priority to a default value.
> +
> +    type: function
> +
> +    # Input
> +
> +    - `priority` (number): How to prioritise the value (high number -> lower priority, low number -> higher priority )

```suggestion
    - `priority` (number): How to prioritise the value (high number -> lower priority, low number -> higher priority)
```
