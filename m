From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: migrate trivial files to doc-comment format
Date: Thu, 04 Apr 2024 04:36:17 +0000
Message-ID: <299986.rc1550910654@nixpkgs.nixlore.dev>
In-Reply-To: <299986.patch.4f2c6061549b@nixpkgs.nixlore.dev>
References: <299986@nixpkgs.nixlore.dev> <299986.patch.4f2c6061549b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299986#discussion_r1550910654
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/systems.nix b/lib/tests/systems.nix
> @@ -19,6 +19,13 @@ let
> [...]
>            version of Nixpkgs.
> +
> +
> +    # Inputs
> +
> +    `sys`
> +
> +    : 1\. Function argument

Given that this is back to a normal comment, the extra info there doesn't help at all because it won't be rendered anywhere else.

```suggestion
```
