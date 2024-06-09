From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.ufal-chu-liu-edmonds: init at 1.0.3
Date: Sun, 09 Jun 2024 07:34:09 +0000
Message-ID: <318339.rc1632197706@nixpkgs.nixlore.dev>
In-Reply-To: <318339.patch.d473784f5c6b@nixpkgs.nixlore.dev>
References: <318339@nixpkgs.nixlore.dev> <318339.patch.d473784f5c6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318339#discussion_r1632197706
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ufal-chu-liu-edmonds/default.nix b/pkgs/development/python-modules/ufal-chu-liu-edmonds/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    pname = "ufal.chu_liu_edmonds";
> +    inherit version;
> +    hash = "sha256-v3tv6cYWoFPPgaO6KXR2uUk3MsZ458Tz5wKeFW8fzNE=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +    wheel

```suggestion
```

Doesn't seem to be needed.
