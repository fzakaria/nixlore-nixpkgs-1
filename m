From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tt-metal: init at 0.59.1
Date: Thu, 03 Jul 2025 15:22:18 +0000
Message-ID: <421169.rc2183076843@nixpkgs.nixlore.dev>
In-Reply-To: <421169.patch.34821176ef52@nixpkgs.nixlore.dev>
References: <421169@nixpkgs.nixlore.dev> <421169.patch.34821176ef52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421169#discussion_r2183076843
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tt-metal/package.nix b/pkgs/by-name/tt/tt-metal/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +    hwloc
> +  ];
> +
> +  # Fixes the parallel hook crashing in the fixupPhase with no error.
> +  noAuditTmpdir = true;
> +
> +  meta = {
> +    description = "TT-NN operator library, and TT-Metalium low level kernel programming model.";

```suggestion
    description = "TT-NN operator library, and TT-Metalium low level kernel programming model";
```
