From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _64gram: init at 1.1.15
Date: Sun, 24 Mar 2024 05:08:27 +0000
Message-ID: <294909.rc1536739120@nixpkgs.nixlore.dev>
In-Reply-To: <294909.patch.7257398f828a@nixpkgs.nixlore.dev>
References: <294909@nixpkgs.nixlore.dev> <294909.patch.7257398f828a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294909#discussion_r1536739120
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_6/_64gram/package.nix b/pkgs/by-name/_6/_64gram/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    rev = "v${version}";
> +
> +    fetchSubmodules = true;
> +    hash = "sha256-3HLRv8RTyyfnjMF7w+euSOj6SbxlxOuczap5Nlizsvg=";
> +  };
> +
> +  meta = with lib; {
> +    description = "64Gram (unofficial Telegram Desktop)";

```suggestion
    description = "An unofficial Telegram Desktop providing Windows 64bit build and extra features";
```

The description should make sense, but does not necessarily need to be taken from the repository description.
