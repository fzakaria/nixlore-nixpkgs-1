From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nodezator: init at 1.5.4
Date: Sun, 16 Feb 2025 21:43:28 +0000
Message-ID: <378920.rc1957421239@nixpkgs.nixlore.dev>
In-Reply-To: <378920.patch.474b88cab98d@nixpkgs.nixlore.dev>
References: <378920@nixpkgs.nixlore.dev> <378920.patch.474b88cab98d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378920#discussion_r1957421239
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nodezator/package.nix b/pkgs/by-name/no/nodezator/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    pygame-ce
> +    numpy
> +  ];
> +
> +  meta = {
> +    description = "Generalist Python node editor";
> +    homepage = "https://nodezator.com";
> +    changelog = "https://github.com/IndiePython/nodezator/releases";

Good try, but:
```suggestion
    changelog = "https://github.com/IndiePython/nodezator/releases/tag/v${version}";
```
