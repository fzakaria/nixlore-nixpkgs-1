From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sat, 16 Dec 2023 03:30:40 +0000
Message-ID: <272380.rc1428664695@nixpkgs.nixlore.dev>
In-Reply-To: <272380.patch.62d13413f428@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.patch.62d13413f428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1428664695
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/mitm-cache/default.nix b/pkgs/build-support/mitm-cache/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  passthru.fetch = callPackage ./fetch.nix { };
> +
> +  meta = with lib; {
> +    description = "A MITM caching proxy for use in nixpkgs";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ chayleaf ];

nit
```suggestion
    maintainers = with maintainers; [ chayleaf ];
    mainProgram = "mitm-cache";
```
