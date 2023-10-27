From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hof: init at 0.6.9-beta.1
Date: Fri, 27 Oct 2023 20:28:53 +0000
Message-ID: <263683.rc1375016441@nixpkgs.nixlore.dev>
In-Reply-To: <263683.patch.f4131a43fa19@nixpkgs.nixlore.dev>
References: <263683@nixpkgs.nixlore.dev> <263683.patch.f4131a43fa19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263683#discussion_r1375016441
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hof/package.nix b/pkgs/by-name/ho/hof/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    repo   = "hof";
> +    rev    = "v${version}";
> +    hash   = "sha256-4yVP6DRHrsp52VxBhr7qppPhInYEsvPbIfxxQcRwHTw=";
> +  };
> +
> +  vendorHash = "sha256-cDUcYwcxPn+9TEP5lhVJXofijCZX94Is+Qt41PqUgjI=";
> +
> +  subPackages = [ ".hof/shadow/cli/cmd/hof/main.go" ];

should this be cmd/hof ?

https://github.com/hofstadter-io/hof/blob/_dev/.github/workflows/hof.yml#L69C25-L69C34
