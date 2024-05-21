From: "dawidd6" <dawidd6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] chart-releaser: init at v1.6.1
Date: Tue, 21 May 2024 18:33:45 +0000
Message-ID: <313376.rc1608772664@nixpkgs.nixlore.dev>
In-Reply-To: <313376.patch.ac4f42209281@nixpkgs.nixlore.dev>
References: <313376@nixpkgs.nixlore.dev> <313376.patch.ac4f42209281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313376#discussion_r1608772664
X-GitHub-Login: dawidd6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chart-releaser/package.nix b/pkgs/by-name/ch/chart-releaser/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-8+O9JErEB1Z/zlrWm975v5Qf0YG0lbPcjY5LlDKw8U4=";
> +
> +  };
> +
> +  # Don't run tests.
> +  doCheck = false;
> +  doInstallCheck = false;

```suggestion
```

Build succeeds without this line.
