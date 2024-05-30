From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eta: init at 1.0.1
Date: Thu, 30 May 2024 23:50:02 +0000
Message-ID: <316022.rc1621527283@nixpkgs.nixlore.dev>
In-Reply-To: <316022.patch.ce3c0ade8578@nixpkgs.nixlore.dev>
References: <316022@nixpkgs.nixlore.dev> <316022.patch.ce3c0ade8578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316022#discussion_r1621527283
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/eta/package.nix b/pkgs/by-name/et/eta/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "aioobe";
> +    repo = "eta";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-UQ8ZoxFAy5dKtXTLwPolPMd7YJeEjsK639RkGCMY6rU=";
> +  };
> +

Have you tried

```suggestion

  outputs = [ "out" "man" ];

```

?
