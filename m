From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hof: init at 0.6.9-beta.1
Date: Sat, 18 Nov 2023 11:16:39 +0000
Message-ID: <263683.rc1398190380@nixpkgs.nixlore.dev>
In-Reply-To: <263683.rc1398183686@nixpkgs.nixlore.dev>
References: <263683@nixpkgs.nixlore.dev> <263683.rc1398183686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263683#discussion_r1398190380
X-GitHub-Login: happysalada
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

Haha, no worries. I personally prefer not using rec, but its definitely a matter of preference.

I would say if you feel strongly about it either way feel free to argue it, i think we are open in the community.

If you dont have any strong feelings about it, feel free to go with the flow, your PR will get merged faster :-)
