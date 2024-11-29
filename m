From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] conduktor-ctl: init at 0.4.0
Date: Fri, 29 Nov 2024 08:58:27 +0000
Message-ID: <355458.rc1863174262@nixpkgs.nixlore.dev>
In-Reply-To: <355458.rc1863169596@nixpkgs.nixlore.dev>
References: <355458@nixpkgs.nixlore.dev> <355458.rc1863169596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355458#discussion_r1863174262
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/conduktor-ctl/package.nix b/pkgs/by-name/co/conduktor-ctl/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    owner = "conduktor";
> +    repo = "ctl";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-1keo9nL+vC8jYSvKkEyj2ridhKyu7ekyTJTk0/7gTHY=";
> +  };
> +
> +  vendorHash = "sha256-HoIRw72Rxonwozqqz8z+YtZDKIJ6k5pqjf/EQFkhDik=";
> +

```suggestion
  ldflags = [ "-X=utils.version=${version}" ];
```

https://github.com/conduktor/ctl/blob/27c023017b09145b8fa0c0ad84b0c7def4461053/utils/version.go#L3
