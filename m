From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libamqpcpp: build with cmake support
Date: Tue, 12 Nov 2024 12:09:33 +0000
Message-ID: <349764.rc1837994309@nixpkgs.nixlore.dev>
In-Reply-To: <349764.patch.09f9e5f3b658@nixpkgs.nixlore.dev>
References: <349764@nixpkgs.nixlore.dev> <349764.patch.09f9e5f3b658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349764#discussion_r1837994309
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libamqpcpp/package.nix b/pkgs/by-name/li/libamqpcpp/package.nix
> @@ -1,29 +1,35 @@
> [...]
>      repo = "AMQP-CPP";
> -    rev = "v${version}";
> +    rev = "v${finalAttrs.version}";
>      sha256 = "sha256-iaOXdDIJOBXHyjE07CvU4ApTh71lmtMCyU46AV+MGXQ=";
>    };
>  
>    buildInputs = [ openssl ];
> +  nativeBuildInputs = [ cmake ];

```suggestion
  nativeBuildInputs = [ cmake ];

  buildInputs = [ openssl ];
```
