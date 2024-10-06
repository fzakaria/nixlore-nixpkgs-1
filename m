From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] timew-sync-client: init at 1.0.1-unstable-2024-08-05
Date: Sun, 06 Oct 2024 12:10:06 +0000
Message-ID: <326945.rc1789057094@nixpkgs.nixlore.dev>
In-Reply-To: <326945.r2350518348@nixpkgs.nixlore.dev>
References: <326945@nixpkgs.nixlore.dev> <326945.r2350518348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326945#discussion_r1789057094
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/timew-sync-client/default.nix b/pkgs/applications/misc/timew-sync-client/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    jwcrypto
> +    pyjwt
> +    six
> +    colorama
> +  ];
> +
> +  # no tests
> +  doCheck = false;

```suggestion
```

Doesn't seem necessary to disable tests when there aren't any
