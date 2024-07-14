From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: add getFirstOutput
Date: Sun, 14 Jul 2024 14:13:27 +0000
Message-ID: <327114.rc1677143683@nixpkgs.nixlore.dev>
In-Reply-To: <327114.patch.98384afab5a1@nixpkgs.nixlore.dev>
References: <327114@nixpkgs.nixlore.dev> <327114.patch.98384afab5a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327114#discussion_r1677143683
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1798,6 +1798,43 @@ rec {
> [...]
> +    `pkg`
> +
> +    : 2\. Function argument
> +
> +    # Type
> +
> +    ```
> +    getOutput' :: [String] -> Derivation -> String

Ah, also, this has long been a lie because of `... or pkg` which returns an attrset
