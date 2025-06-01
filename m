From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib: Add documentation for `mkOverride`
Date: Sun, 01 Jun 2025 18:20:02 +0000
Message-ID: <412746.rc2119395548@nixpkgs.nixlore.dev>
In-Reply-To: <412746.patch.84c4dbc7652d@nixpkgs.nixlore.dev>
References: <412746@nixpkgs.nixlore.dev> <412746.patch.84c4dbc7652d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412746#discussion_r2119395548
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1377,6 +1377,41 @@ let
> [...]
> +    }
> +    ```
> +
> +    # How it works
> +
> +    Values have metadata attached to them. One of these fields is a number called "priority".
> +    When evaluating the inputs assigned to an option, the value with the highest priority wins.
> +    (Again, remember the lower the number, the higher the priority!)

```suggestion
```

Covered in earlier suggestions
