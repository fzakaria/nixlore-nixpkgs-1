From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.confusable-homoglyphs: init at 3.3.1
Date: Mon, 23 Sep 2024 04:58:04 +0000
Message-ID: <343821.rc1770771829@nixpkgs.nixlore.dev>
In-Reply-To: <343821.patch.471b57a2549f@nixpkgs.nixlore.dev>
References: <343821@nixpkgs.nixlore.dev> <343821.patch.471b57a2549f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343821#discussion_r1770771829
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/confusable-homoglyphs/default.nix b/pkgs/development/python-modules/confusable-homoglyphs/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  ];
> +
> +  meta =
> +    let
> +      inherit (lib) licenses maintainers;
> +    in
> +    {
> +      description = "Detect confusable usage of unicode homoglyphs, prevent homograph attacks.";

```suggestion
      description = "Detect confusable usage of unicode homoglyphs, prevent homograph attacks";
```
> Not end with a period (or any punctuation for that matter).

https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
