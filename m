From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-f: init at 1.1.5
Date: Tue, 02 Apr 2024 13:04:38 +0000
Message-ID: <299555.rc1547842113@nixpkgs.nixlore.dev>
In-Reply-To: <299555.patch.b4f96d2b981a@nixpkgs.nixlore.dev>
References: <299555@nixpkgs.nixlore.dev> <299555.patch.b4f96d2b981a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299555#discussion_r1547842113
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-f/package.nix b/pkgs/by-name/gh/gh-f/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    makeWrapper
> +  ];
> +
> +  installPhase = ''
> +    install -D -m744 "gh-f" "$out/bin/gh-f"
> +  '';
> +
> +  postInstall = ''

```suggestion
  postFixup = ''
```
