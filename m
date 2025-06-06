From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netcap: init at 0.6.11
Date: Fri, 06 Jun 2025 23:32:50 +0000
Message-ID: <414553.rc2133073837@nixpkgs.nixlore.dev>
In-Reply-To: <414553.patch.b59f175fc8c5@nixpkgs.nixlore.dev>
References: <414553@nixpkgs.nixlore.dev> <414553.patch.b59f175fc8c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414553#discussion_r2133073837
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netcap/package.nix b/pkgs/by-name/ne/netcap/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +    [
> +      libpcap
> +    ]
> +    ++ lib.optionals withDpi [
> +      ndpi
> +    ];
> +
> +  propagatedBuildInputs = lib.optionals withDpi [

```suggestion
```

or why did you use `propagatedBuildInputs` here?
