From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tre: 0.8.0 -> 0.9.0
Date: Tue, 21 Jan 2025 14:38:21 +0000
Message-ID: <365785.rc1923848144@nixpkgs.nixlore.dev>
In-Reply-To: <365785.patch.26f9a8662c21@nixpkgs.nixlore.dev>
References: <365785@nixpkgs.nixlore.dev> <365785.patch.26f9a8662c21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365785#discussion_r1923848144
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tre/package.nix b/pkgs/by-name/tr/tre/package.nix
> @@ -1,30 +1,57 @@
> [...]
> -    })
> +  outputs = [
> +    "out"
> +    "dev"
> +  ];
> +
> +  nativeBuildInputs = [
> +    autoreconfHook

```suggestion
```
Has no useful effect if you then overwrite autoreconfPhase.
