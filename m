From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmctl: init at v0.99-unstable-2024-05-14
Date: Mon, 24 Jun 2024 09:48:11 +0000
Message-ID: <321521.rc1650715510@nixpkgs.nixlore.dev>
In-Reply-To: <321521.patch.afd9d6012029@nixpkgs.nixlore.dev>
References: <321521@nixpkgs.nixlore.dev> <321521.patch.afd9d6012029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321521#discussion_r1650715510
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vm/vmctl/package.nix b/pkgs/by-name/vm/vmctl/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    sha256 = "sha256-yDgaY2RJXBjWkMSQb4JaJzMGLFzowfOGixSRzzv2iIk=";
> +  };
> +
> +  dontBuild = true;
> +  doCheck = true;
> +
> +  nativeCheckInputs = [ shellcheck ];
> +

```suggestion
```

We don't want to fail this package if shellcheck gets updated and adds new checks.
