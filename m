From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-classroom: init at 0.1.14
Date: Wed, 16 Apr 2025 21:43:39 +0000
Message-ID: <399196.rc2047811957@nixpkgs.nixlore.dev>
In-Reply-To: <399196.patch.1aa67c9db1d0@nixpkgs.nixlore.dev>
References: <399196@nixpkgs.nixlore.dev> <399196.patch.1aa67c9db1d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399196#discussion_r2047811957
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-classroom/package.nix b/pkgs/by-name/gh/gh-classroom/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    "-s"
> +    "-w"
> +    "-X main.Version=${finalAttrs.version}"
> +  ];
> +
> +  meta = {
> +    homepage = "https://github.com/github/gh-classroom";
> +    description = "gh-classroom is an Extension for the GitHub CLI, that enhances it for educators using GitHub classroom";

https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
> Not start with the package name.
```suggestion
    description = "Extension for the GitHub CLI, that enhances it for educators using GitHub classroom";
```
