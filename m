From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotlin-interactive-shell: init at 0.5.2
Date: Sat, 04 May 2024 19:53:48 +0000
Message-ID: <285902.rc1590110561@nixpkgs.nixlore.dev>
In-Reply-To: <285902.patch.7810f988174b@nixpkgs.nixlore.dev>
References: <285902@nixpkgs.nixlore.dev> <285902.patch.7810f988174b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285902#discussion_r1590110561
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kotlin-interactive-shell/package.nix b/pkgs/by-name/ko/kotlin-interactive-shell/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Kotlin";
> +    repo = "kotlin-interactive-shell";
> +    rev = "v${version}";
> +    hash = "sha256-3DTyo7rPswpEVzFkcprT6FD+ITGJ+qCXFKXEGoCK+oE=";
> +  };
> +
> +  mvnHash = "sha256-MPMGj6lWl38oczBHpOny3eLuBVG0h0VqN4DNdaJY2ps";

```suggestion
  mvnHash = "sha256-m1o0m0foqJhEzWjC9behBeld5HT08WClcZN2xc3fZrI=";
```
since we changed pname, that also changed
