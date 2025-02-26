From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age-plugin-se: init at 0.1.4
Date: Wed, 26 Feb 2025 15:38:00 +0000
Message-ID: <382902.rc1971841395@nixpkgs.nixlore.dev>
In-Reply-To: <382902.patch.0012df53404c@nixpkgs.nixlore.dev>
References: <382902@nixpkgs.nixlore.dev> <382902.patch.0012df53404c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382902#discussion_r1971841395
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/age-plugin-se/package.nix b/pkgs/by-name/ag/age-plugin-se/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    let
> +      swift-crypto = fetchFromGitHub {
> +        owner = "apple";
> +        repo = "swift-crypto";
> +        # FIXME: Update to a newer version once https://github.com/NixOS/nixpkgs/issues/343210 is fixed
> +        # This is the last version to support swift tools 5.8 which is newest version supported by nixpkgs:
> +        # https://github.com/apple/swift-crypto/commit/35703579f63c2518fc929a1ce49805ba6134137c
> +        rev = "3.7.1";

```suggestion
        tag = "3.7.1";
```

sorry, I missed this one as well. And you can squash it all into one init commit IMO, this is a trivial change that I don't need credit for
