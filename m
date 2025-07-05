From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crates-lsp: init at version 0.4.3
Date: Sat, 05 Jul 2025 10:37:21 +0000
Message-ID: <380675.rc2187081798@nixpkgs.nixlore.dev>
In-Reply-To: <380675.patch.f2dc774b222b@nixpkgs.nixlore.dev>
References: <380675@nixpkgs.nixlore.dev> <380675.patch.f2dc774b222b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380675#discussion_r2187081798
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crates-lsp/package.nix b/pkgs/by-name/cr/crates-lsp/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "MathiasPius";
> +    repo = "crates-lsp";
> +    rev = "v${version}";
> +    hash = "sha256-331HbziZPb+y292mlElQec8VKzL2afVAZ/QY3iMdPo8=";
> +  };
> +
> +  useFetchCargoVendor = true;

Judging by #421558, this is not required anymore, I think.

```suggestion
```

@TomaSajt correct?
