From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waybar-lyric: init at 0.10.0
Date: Thu, 03 Jul 2025 15:47:13 +0000
Message-ID: <422096.rc2183134557@nixpkgs.nixlore.dev>
In-Reply-To: <422096.patch.9f0ba6c169f7@nixpkgs.nixlore.dev>
References: <422096@nixpkgs.nixlore.dev> <422096.patch.9f0ba6c169f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422096#discussion_r2183134557
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waybar-lyric/package.nix b/pkgs/by-name/wa/waybar-lyric/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-glY0W/fB57pYrAhIxYSnkJBmqeN6vy0cwrS71CnKeK4=";
> +  };
> +
> +  vendorHash = "sha256-DBtSC+ePl6dvHqB10FyeojnYoT3mmsWAnbs/lZLibl8=";
> +
> +  # Disable tests
> +  # Tests fail with error "ERROR Failed to create cache directory", although program works as intended

Anyway we could fix the tests?

```suggestion
  # Tests fail with error "ERROR Failed to create cache directory"
```
