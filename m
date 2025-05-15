From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wtf: init at 0.5.7
Date: Thu, 15 May 2025 12:42:16 +0000
Message-ID: <407342.rc2091085198@nixpkgs.nixlore.dev>
In-Reply-To: <407342.patch.64b81fdebfa8@nixpkgs.nixlore.dev>
References: <407342@nixpkgs.nixlore.dev> <407342.patch.64b81fdebfa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407342#discussion_r2091085198
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wt/wtf/package.nix b/pkgs/by-name/wt/wtf/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "0vercl0k";
> +    repo = "wtf";
> +    tag = "v${version}";
> +    hash = "sha256-lfPx9RQEW457VQkDbvu/D9EFZrdNLz2ToQ9dfa7+tzY=";
> +  };
> +
> +  nativeBuildInputs = [ pkgs.cmake pkgs.ninja pkgs.pkg-config ];

```suggestion
  nativeBuildInputs = [ cmake ninja pkg-config ];
```
