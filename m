From: "thrix" <thrix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] toolhive: init at 0.0.47
Date: Fri, 15 Aug 2025 15:40:41 +0000
Message-ID: <420384.rc2279316167@nixpkgs.nixlore.dev>
In-Reply-To: <420384.rc2236731651@nixpkgs.nixlore.dev>
References: <420384@nixpkgs.nixlore.dev> <420384.rc2236731651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420384#discussion_r2279316167
X-GitHub-Login: thrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/toolhive/package.nix b/pkgs/by-name/to/toolhive/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-FXJUEEyCw7ChuzmSAzwXd2LoJXT6vpH+j3muXx5TjPI=";
> +  };
> +
> +  vendorHash = "sha256-aP923ezK4/2zTaU9QQLUmNN6KIddOaTlpsYMT2flRaE=";
> +
> +  # Allow Go version override
> +  allowGoReference = false;

```suggestion
```
