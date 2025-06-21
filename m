From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] advance-touch: init at 1.0.2
Date: Sat, 21 Jun 2025 22:53:52 +0000
Message-ID: <418493.rc2160173869@nixpkgs.nixlore.dev>
In-Reply-To: <418493.patch.f4da3ed0b1e9@nixpkgs.nixlore.dev>
References: <418493@nixpkgs.nixlore.dev> <418493.patch.f4da3ed0b1e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418493#discussion_r2160173869
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/advance-touch/package.nix b/pkgs/by-name/ad/advance-touch/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "tanrax";
> +    repo = "terminal-AdvancedNewFile";
> +    rev = "a6306bcb0ab4d4024d336ae803f9713499e098e4";
> +    sha256 = "sha256-c7vRUtlPuHQPMaVvK8u1esdLaExzl9RMZQs+CMLLkVY=";
> +  };
> +
> +  propagatedBuildInputs = with python3.pkgs; [ click ];

```suggestion
  dependencies = with python3.pkgs; [ click ];
```
