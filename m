From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jsonschema-cli: init at 0.29.0
Date: Mon, 17 Feb 2025 13:57:20 +0000
Message-ID: <382774.rc1958284992@nixpkgs.nixlore.dev>
In-Reply-To: <382774.rc1958192417@nixpkgs.nixlore.dev>
References: <382774@nixpkgs.nixlore.dev> <382774.rc1958192417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382774#discussion_r1958284992
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/jsonschema-cli/package.nix b/pkgs/by-name/js/jsonschema-cli/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +          '';
> +    };
> +
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "A fast command-line tool for JSON Schema validation";

I have just extracted this description from their documents.

```console
> rg -F 'description = "' | wc -l
59712

> rg 'description = "[Aa] ' | wc -l
3061
```

Agreed that the absence of the 'A' prefix is the majority. Furthermore, a major tool fzf's description was renamed.

https://github.com/NixOS/nixpkgs/commit/bcd44e224fd68ce7d269b4f44d24c2220fd821e7#diff-1c964836b83557cecc31ba8ad2391b79db9deb010308dccc8ee86f099f2954eeR84
