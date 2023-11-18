From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hof: init at 0.6.9-beta.1
Date: Sat, 18 Nov 2023 10:55:14 +0000
Message-ID: <263683.rc1398187821@nixpkgs.nixlore.dev>
In-Reply-To: <263683.rc1398183686@nixpkgs.nixlore.dev>
References: <263683@nixpkgs.nixlore.dev> <263683.rc1398183686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263683#discussion_r1398187821
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hof/package.nix b/pkgs/by-name/ho/hof/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  inherit pname version;
> +
> +  src = fetchFromGitHub {
> +    owner  = "hofstadter-io";
> +    repo   = "hof";
> +    rev    = "v${version}";
> +    hash   = "sha256-4yVP6DRHrsp52VxBhr7qppPhInYEsvPbIfxxQcRwHTw=";
> +  };

as far as I know rec is preferred in this case but I also don't care too much to be honest.
